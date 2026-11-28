/*
clk_enable is used to create an one clock cycle enable signal that is 
synchronized to CLOCK_50 whenever the slow_clk signal transitions from low to high.
It takes in an one bit input of clock(clk), one bit input of a slow clock (slow_clk)
and outputs an one bit enable signal
*/
module clk_enable (clk, slow_clk, enable);
	input  logic clk; // Fast clock 
	input  logic slow_clk; // Slow divided clock
   output logic enable; // enable signal for slower clock
   logic slow_clk_reg;

   always_ff @(posedge clk) begin
       slow_clk_reg <= slow_clk; // saves older version of slow clock
   end

   assign enable = (slow_clk && !slow_clk_reg); // checks if slow clk is a positive edge
endmodule 