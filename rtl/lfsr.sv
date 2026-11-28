// Creates LFSR
// Inputs are clock for sync updates, reset for resetting the whole game
// Output is q the "random" 10 bit number
module lfsr(clk, reset, random_shape);
	input logic  clk, reset;
	logic[9:0] q;
	logic feedback;
	output logic [2:0] random_shape;
			 
	
	assign feedback = ~(q[9] ^ q[6]);
	
	always_ff @(posedge clk) begin
		if(reset)
			q <= 10'b0000000000; // if its reset set it back to 0
		else
			 //q <= {feedback, q[9:1]};                         
											
			q <= {q[8:0], feedback}; // left shift
	end
	
	always_comb begin
        if (q[2:0] == 3'd7) begin // if the random num is 7 
            random_shape = 3'd0; // just map it to shape 0
        end
        else begin
            random_shape = q[2:0]; // if not just output 0-6 shape
        end
    end
endmodule 