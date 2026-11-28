/*
testbench for clk_enable 
creates a fake slower clock to make sure that enable signal works
when fake slower clock is at positive edge and only outputs one fast clock cycle
*/
module clk_enable_tb();
   logic clk, slow_clk, enable;

   clk_enable ce1 (.*);

   parameter CLOCK_PERIOD = 10;
	
	initial begin
		clk <= 0;
		forever #(CLOCK_PERIOD/2) clk <= ~clk;
	end

   initial begin
		slow_clk <= 0; repeat(5) @(posedge clk); 
		slow_clk <= 1; repeat(10) @(posedge clk); // raise slow clock 
      slow_clk <= 0; repeat(10) @(posedge clk); // lower slow clock
      slow_clk <= 1; repeat(5) @(posedge clk);
		slow_clk <= 0; repeat(10) @(posedge clk);

		$stop;
    end
endmodule 