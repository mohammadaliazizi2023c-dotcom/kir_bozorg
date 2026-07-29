`timescale 1ns/1ps

module tb_apb_bus;

   localparam logic [31:0] MUL_A_ADDR      = 32'h0000_0000;
   localparam logic [31:0] MUL_B_ADDR      = 32'h0000_0004;
   localparam logic [31:0] MUL_RESULT_ADDR = 32'h0000_0008;
   localparam logic [31:0] MUL_START_ADDR  = 32'h0000_000C;

   localparam logic [31:0] PWM_PERIOD_ADDR = 32'h0000_1000;
   localparam logic [31:0] PWM_PULSE_ADDR  = 32'h0000_1004;
   localparam logic [31:0] PWM_SIZE_ADDR   = 32'h0000_1008;
   localparam logic [31:0] PWM_ENABLE_ADDR = 32'h0000_100C;

   localparam logic [15:0] OPERAND_A       = 16'd4;
   localparam logic [15:0] OPERAND_B       = 16'd6;
   localparam logic [31:0] EXPECTED_RESULT = 32'd24;
   localparam logic [31:0] EXPECTED_PERIOD = EXPECTED_RESULT;
   localparam logic [31:0] EXPECTED_PULSE  = EXPECTED_RESULT / 2;
   localparam logic [31:0] EXPECTED_SIZE   = EXPECTED_RESULT / 4;

   logic        PCLK;
   logic        PRESETn;
   logic [31:0] PADDR;
   logic        PSEL;
   logic        PENABLE;
   logic        PWRITE;
   logic [31:0] PWDATA;
   logic        PREADY;
   logic [31:0] PRDATA;
   logic        PSLAVEERR;
   logic [7:0]  PWM;

   logic [31:0] multiplication_result;
   integer      read_wait_cycles;
   integer      pwm_wait_cycles;

   apb_bus dut
   (
      .PCLK      (PCLK),
      .PRESETn   (PRESETn),
      .PADDR     (PADDR),
      .PSEL      (PSEL),
      .PENABLE   (PENABLE),
      .PWRITE    (PWRITE),
      .PWDATA    (PWDATA),
      .PREADY    (PREADY),
      .PRDATA    (PRDATA),
      .PSLAVEERR (PSLAVEERR),
      .PWM       (PWM)
   );

   // 100 MHz clock
   initial PCLK = 1'b0;
   always #5 PCLK = ~PCLK;

   task automatic apb_write
   (
      input logic [31:0] address,
      input logic [31:0] data
   );
      begin
         // APB setup phase
         @(posedge PCLK);
         PADDR   = address;
         PWDATA  = data;
         PWRITE  = 1'b1;
         PSEL    = 1'b1;
         PENABLE = 1'b0;

         // APB access phase
         @(posedge PCLK);
         PENABLE = 1'b1;

         @(negedge PCLK);
         #1;
         if (PREADY !== 1'b1)
            $fatal(1, "APB write to 0x%08h did not complete", address);

         if (PSLAVEERR !== 1'b0)
            $fatal(1, "APB write to 0x%08h returned PSLAVEERR", address);

         // Return the bus to its idle state
         @(posedge PCLK);
         PADDR   = 32'd0;
         PWDATA  = 32'd0;
         PWRITE  = 1'b0;
         PSEL    = 1'b0;
         PENABLE = 1'b0;
      end
   endtask

   task automatic apb_read
   (
      input  logic [31:0] address,
      output logic [31:0] data,
      output integer      wait_cycles
   );
      begin
         // APB setup phase
         @(posedge PCLK);
         PADDR   = address;
         PWDATA  = 32'd0;
         PWRITE  = 1'b0;
         PSEL    = 1'b1;
         PENABLE = 1'b0;

         // APB access phase
         @(posedge PCLK);
         PENABLE   = 1'b1;
         wait_cycles = 0;

         @(negedge PCLK);
         while (PREADY !== 1'b1) begin
            wait_cycles = wait_cycles + 1;

            if (wait_cycles > 100)
               $fatal(1, "APB read from 0x%08h timed out", address);

            @(negedge PCLK);
         end

         #1;
         if (PSLAVEERR !== 1'b0)
            $fatal(1, "APB read from 0x%08h returned PSLAVEERR", address);

         data = PRDATA;

         // Return the bus to its idle state
         @(posedge PCLK);
         PADDR   = 32'd0;
         PWRITE  = 1'b0;
         PSEL    = 1'b0;
         PENABLE = 1'b0;
      end
   endtask

   initial begin
      PRESETn = 1'b0;
      PADDR   = 32'd0;
      PSEL    = 1'b0;
      PENABLE = 1'b0;
      PWRITE  = 1'b0;
      PWDATA  = 32'd0;

      repeat (3) @(posedge PCLK);
      @(negedge PCLK);
      PRESETn = 1'b1;

      // 1. Load multiplication operand A.
      apb_write(MUL_A_ADDR, {16'd0, OPERAND_A});

      // 2. Load multiplication operand B.
      apb_write(MUL_B_ADDR, {16'd0, OPERAND_B});

      // 3. Start multiplication.
      apb_write(MUL_START_ADDR, 32'd1);

      // 4. Read the result. PREADY must keep this read waiting until done.
      apb_read(MUL_RESULT_ADDR, multiplication_result, read_wait_cycles);

      if (read_wait_cycles == 0)
         $fatal(1, "Multiplier result read did not use a PREADY wait state");

      if (multiplication_result !== EXPECTED_RESULT)
         $fatal(
            1,
            "Wrong multiplication result: expected %0d, received %0d",
            EXPECTED_RESULT,
            multiplication_result
         );

      // 5. Configure the PWM period with the multiplication result.
      apb_write(PWM_PERIOD_ADDR, multiplication_result);

      // 6. Configure the PWM pulse with half of the result.
      apb_write(PWM_PULSE_ADDR, multiplication_result / 2);

      // 7. Configure the PWM size with one quarter of the result.
      apb_write(PWM_SIZE_ADDR, multiplication_result / 4);

      // 8. Start the PWM.
      apb_write(PWM_ENABLE_ADDR, 32'd1);

      // Confirm that the PWM reaches its programmed HIGH value.
      pwm_wait_cycles = 0;
      while (PWM !== EXPECTED_SIZE[7:0]) begin
         @(posedge PCLK);
         #1;
         pwm_wait_cycles = pwm_wait_cycles + 1;

         if (pwm_wait_cycles > 10)
            $fatal(1, "PWM did not enter the HIGH state");
      end

      // Confirm that the PWM reaches the LOW part of the cycle.
      pwm_wait_cycles = 0;
      while (PWM !== 8'd0) begin
         @(posedge PCLK);
         #1;
         pwm_wait_cycles = pwm_wait_cycles + 1;

         if (pwm_wait_cycles > EXPECTED_PERIOD + 10)
            $fatal(1, "PWM did not enter the LOW state");
      end

      // Confirm that the next PWM period begins.
      pwm_wait_cycles = 0;
      while (PWM !== EXPECTED_SIZE[7:0]) begin
         @(posedge PCLK);
         #1;
         pwm_wait_cycles = pwm_wait_cycles + 1;

         if (pwm_wait_cycles > EXPECTED_PERIOD + 10)
            $fatal(1, "PWM did not begin its next period");
      end

      $display(
         "PASS: %0d * %0d = %0d, PWM period=%0d pulse=%0d size=%0d",
         OPERAND_A,
         OPERAND_B,
         multiplication_result,
         EXPECTED_PERIOD,
         EXPECTED_PULSE,
         EXPECTED_SIZE
      );

      $finish;
   end

   // Global timeout in case the DUT becomes stuck.
   initial begin
      #100000;
      $fatal(1, "Testbench timed out");
   end

endmodule
