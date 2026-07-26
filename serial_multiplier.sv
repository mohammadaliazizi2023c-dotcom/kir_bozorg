module serial_multiplier (

   input logic         clk,
   input logic         rstn,

   input logic [15:0]  a,
   input logic [15:0]  b,

   input logic         start,

   output logic [31:0] out,
   output logic        done

);

enum { IDLE, RUN, DONE } state, next_state;

logic [31:0] a_reg;
logic [15:0] b_reg;
logic [3:0] cnt;

logic load, shift;

// a register
always_ff@(posedge clk, negedge rstn)
begin
   if (rstn == 1'b0)
      a_reg <= '0;
   else
      if (load == 1'b1)
         a_reg <= {16'd0,a};
      else
	 if (shift == 1'b1)
             a_reg <= {a_reg[30:0],1'b0};
end

// b register
always_ff@(posedge clk, negedge rstn)
begin
   if (rstn == 1'b0)
      b_reg <= '0;
   else
      if (load == 1'b1)
         b_reg <= b;
      else
         if (shift == 1'b1)
            b_reg <= {1'b0,b_reg[15:1]};
end

// datapath
always_ff@(posedge clk, negedge rstn)
begin
   if (rstn == 1'b0)
      out <= '0;
   else
      if (load == 1'b1)
         out <= '0;
         else 
         if (b_reg[0] == 1'b1)
            out <= out + a_reg;
end

// FSM
always_ff@(posedge clk, negedge rstn)
begin
if (rstn==1'b0)
   state <= IDLE;
else
   state <= next_state;
end

always_comb
begin

shift = 0;
load  = 0;
done  = 0;

case (state)
   IDLE:
      if (start == 1'b1)
      begin
         load = 1;
         next_state = RUN;
      end
      else
        next_state = IDLE;

   RUN:
      begin
         shift = 1'b1;
         if (cnt == 4'd15)
            next_state = DONE;
         else
            next_state = RUN;
      end

   DONE:
      begin
         done = 1'b1;
         next_state = IDLE;
      end
 
   default:
      next_state = IDLE;

endcase

end

// counter
always_ff@(posedge clk, negedge rstn)
begin
   if(rstn == 1'b0)
      cnt <= 0;
   else
      if(load == 1'b1)
         cnt <= 0;
      else
         cnt <= cnt+1;
end

endmodule
