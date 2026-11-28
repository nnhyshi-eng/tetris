// Module to account for meta stability 
// Inputs are d which is the input signal a key press,
// clk for sync updates
// Output is q which is input without meta stability
module meta_stability (d,clk,q);
	input  logic  d,clk;
	output logic  q;
			 // Used to store the results after the first flip flop
			 logic  q1;
	// Simulates the input going through two flip flops
	always_ff @(posedge clk) begin
		q1 <= d;
		q  <= q1;
		
	end
endmodule