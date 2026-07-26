module apb_serial_multiplier
(
   input  logic 		PCLK,
   input  logic 		PRESETn,
   input  logic [31:0]	PADDR,
   input  logic  	    PSEL,
   input  logic         PENABLE,
   input  logic 		PWRITE,
   input  logic [31:0]  PWDATA,

   output logic        	PREADY,
   output logic [31:0] 	PRDATA,
   output logic        	PSLAVEERR
);

// *************************************************************************************************
// Constant / signal declarations
// *************************************************************************************************
logic [15:0] mul_a;
logic [15:0] mul_b;
logic [31:0] mul_out;
logic mul_done;
logic mul_start;
logic result_ready;

// *************************************************************************************************
// Logic design
// *************************************************************************************************


// *************************************************************************************************
// Write logic
// *************************************************************************************************

always_ff @(posedge PCLK, negedge PRESETn) begin
    if(PRESETn == 1'b0) begin
// If reset is low, then we reset the registers. and we keep the values of the registers if reset is high.
        mul_a <= '0;
        mul_b <= '0;
        mul_start <= '0;
    end else begin

        if(PENABLE) begin
// Perform register read/write only when APB is in access phase (PSEL=1 and PENABLE=1) 
// If Pwrite is high, then we are writing to the registers.
                if (PSEL) begin
                    if (PWRITE) begin
                    
                        case(PADDR)
                            32'h0000_0000: mul_a <= PWDATA[15:0];
                            32'h0000_0004: mul_b <= PWDATA[15:0];

                            32'h0000_000c:  begin
                                if (PWDATA[0] == 1'b1)
                                mul_start <= 1'b1;
                            end
                        default: begin
                            mul_a <= mul_a;
                            mul_b <= mul_b;
                            mul_start <= mul_start;
                        end
                    
                        endcase                        
                    end

// If PADDR is 0, then we are writing to the first register (mul_a). If PADDR is 4, then we are writing to the second register (mul_b).
                end else begin
                    mul_a <= mul_a;
                    mul_b <= mul_b;
                    mul_start <= mul_start;
                end


        end else begin
            mul_a <= mul_a;
            mul_b <= mul_b;
            mul_start <= mul_start;
        end
    end
end

// Read logic

always_ff @(posedge PCLK, negedge PRESETn) begin
    if (PRESETn == 1'b0) begin
        PRDATA <= '0;
    end
    else begin
        if (PENABLE) begin
            if (PSEL) begin
                    case (PADDR)
                        32'h0000_0008: PRDATA <= mul_out;
                        default: PRDATA <= '0;
                    endcase
            end 
        end
    end
end
always_ff @(posedge PCLK, negedge PRESETn) begin
    if (PRESETn == 1'b0) begin
        result_ready <= 1'b0;
    end
    else begin
        if (mul_start == 1'b1) begin
            result_ready <= 1'b0;
        end
        else if (mul_done == 1'b1) begin
            result_ready <= 1'b1;
        end
    end
end
always_comb begin
    PREADY = 1'b0;

    if (PSEL == 1'b1 && PENABLE == 1'b1) begin

        if (PWRITE == 1'b1) begin
            PREADY = 1'b1;
        end
        else begin
            case (PADDR)

                32'h0000_0008: begin
                    PREADY = result_ready;
                end

                default: begin
                    PREADY = 1'b1;
                end

            endcase
        end
    end
end


    

serial_multiplier serial_multiplier_inst0 (
   .clk  (PCLK   ),
   .rstn (PRESETn),
   .a    (mul_a  ),
   .b    (mul_b  ),

   .start(mul_start),
   .out  (mul_out),    
   .done (mul_done)
    );


assign PSLAVEERR = '0;


endmodule


