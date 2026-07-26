module apb_bus
(
   input  logic        PCLK,
   input  logic        PRESETn,

   input  logic [31:0] PADDR,
   input  logic        PSEL,
   input  logic        PENABLE,
   input  logic        PWRITE,
   input  logic [31:0] PWDATA,

   output logic        PREADY,
   output logic [31:0] PRDATA,
   output logic        PSLAVEERR,

   output logic [7:0]  PWM
);

   // Select signals for each slave
   logic sel_mul;
   logic sel_pwm;
   logic sel_invalid;

   // Response signals from serial multiplier slave
   logic        pready_mul;
   logic [31:0] prdata_mul;
   logic        pslverr_mul;

   // Response signals from PWM slave
   logic        pready_pwm;
   logic [31:0] prdata_pwm;
   logic        pslverr_pwm;

   // Address decoder
   assign sel_mul = PSEL &&
                    (PADDR >= 32'h0000_0000) &&
                    (PADDR <= 32'h0000_0FFF);

   assign sel_pwm = PSEL &&
                    (PADDR >= 32'h0000_1000) &&
                    (PADDR <= 32'h0000_1FFF);

   assign sel_invalid = PSEL && !(sel_mul || sel_pwm);

   // Serial multiplier slave instance
   apb_serial_multiplier u_apb_serial_multiplier
   (
      .PCLK      (PCLK),
      .PRESETn   (PRESETn),
      .PADDR     (PADDR),
      .PSEL      (sel_mul),
      .PENABLE   (PENABLE),
      .PWRITE    (PWRITE),
      .PWDATA    (PWDATA),

      .PREADY    (pready_mul),
      .PRDATA    (prdata_mul),
      .PSLAVEERR (pslverr_mul)
   );

   // PWM slave instance
   APB_PWM u_apb_pwm
   (
      .PCLK      (PCLK),
      .PRESETn   (PRESETn),
      .PADDR     (PADDR),
      .PSEL      (sel_pwm),
      .PENABLE   (PENABLE),
      .PWRITE    (PWRITE),
      .PWDATA    (PWDATA),

      .PREADY    (pready_pwm),
      .PRDATA    (prdata_pwm),
      .PSLAVEERR (pslverr_pwm),

      .PWM       (PWM)
   );

   // Response multiplexer
   always_comb begin
      PREADY    = 1'b0;
      PRDATA    = 32'd0;
      PSLAVEERR = 1'b0;

      if (sel_mul == 1'b1) begin
         PREADY    = pready_mul;
         PRDATA    = prdata_mul;
         PSLAVEERR = pslverr_mul;
      end
      else if (sel_pwm == 1'b1) begin
         PREADY    = pready_pwm;
         PRDATA    = prdata_pwm;
         PSLAVEERR = pslverr_pwm;
      end
      else if (sel_invalid == 1'b1) begin
         PREADY    = PENABLE;
         PRDATA    = 32'd0;
         PSLAVEERR = PENABLE;
      end
   end

endmodule