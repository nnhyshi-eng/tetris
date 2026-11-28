/*
shape_look up module used to look up the position of the blocks relative to the anchor block
that was found on the internet -> mostly used for axis of turning
inputs are 3 bit shape or block, and 2 bit rotation level 0 is no change
outputs are 4 bit dx dy for all 4 blocks for a certain shape

*/
module shape_lookup (shape, rotation, dx0, dy0, dx1, dy1, dx2, dy2, dx3, dy3);
	input logic [2:0] shape;
   input logic [1:0] rotation;

   output logic signed [3:0] dx0, dy0;
   output logic signed [3:0] dx1, dy1;
   output logic signed [3:0] dx2, dy2;
   output logic signed [3:0] dx3, dy3;


	always_comb begin
	// set all of the dx and dy to 0 initially
		dx0 = 0;
		dy0 = 0;
		dx1 = 0;
		dy1 = 0;
		dx2 = 0;
		dy2 = 0;
		dx3 = 0;
		dy3 = 0;
		
		// uses the code of the shape and degree of turn to find out the dx dy for each block in terms of the anchor block
		
		case(shape)
			// O
			// O block shouldn't rotate
			3'd0: begin
				dx0 = 0; dy0 = 0;
				dx1 = 1; dy1 = 0;
				dx2 = 0; dy2 = 1;
				dx3 = 1; dy3 = 1;
				
			//I
			end
			3'd1: begin
				case(rotation)
					2'd0: begin
						dx0 = 0; dy0 = 0;
						dx1 = 1; dy1 = 0;
						dx2 = 2; dy2 = 0;
						dx3 = -1; dy3 = 0;
					end
					2'd1: begin 
						dx0 = 0; dy0 = 0;
						dx1 = 0; dy1 = 1;
						dx2 = 0; dy2 = 2;
						dx3 = 0; dy3 = -1;
					end
					2'd2: begin 
						dx0 = 0; dy0 = 0;
						dx1 = -1; dy1 = 0;
						dx2 = -2; dy2 = 0;
						dx3 = 1; dy3 = 0;
					end
					2'd3: begin
						dx0 = 0; dy0 = 0;
						dx1 = 0; dy1 = -1;
						dx2 = 0; dy2 = -2;
						dx3 = 0; dy3 = 1;
					end
				endcase
			end
			 // S
			 3'd2: begin
			 	case(rotation)
		 			2'd0: begin
						dx0 = 0; dy0 = 0;
						dx1 = -1; dy1 = 0;
						dx2 = 0; dy2 = -1;
						dx3 = 1; dy3 = -1;
					end
					2'd1: begin
						dx0 = 0; dy0 = 0;
						dx1 = 0; dy1 = -1;
						dx2 = 1; dy2 = 0;
						dx3 = 1; dy3 = 1;
					end
					2'd2: begin
						dx0 = 0; dy0 = 0;
						dx1 = 1; dy1 = 0;
						dx2 = 0; dy2 = 1;
						dx3 = -1; dy3 = 1;
					end
					2'd3: begin
						dx0 = 0; dy0 = 0;
						dx1 = 0; dy1 = 1;
						dx2 = -1; dy2 = 0;
						dx3 = -1; dy3 = -1;
					end
				endcase
			end
			// Z
			3'd3: begin
				case(rotation)
					2'd0: begin
						dx0 = 0; dy0 = 0;
						dx1 = 1; dy1 = 0;
						dx2 = 0; dy2 = -1;
						dx3 = -1; dy3 = -1;
					end
					2'd1: begin
						dx0 = 0; dy0 = 0;
						dx1 = 0; dy1 = 1;
						dx2 = 1; dy2 = 0;
						dx3 = 1; dy3 = -1;
					end
					2'd2: begin
						dx0 = 0; dy0 = 0;
						dx1 = -1; dy1 = 0;
						dx2 = 0; dy2 = 1;
						dx3 = 1; dy3 = 1;
					end
					2'd3: begin
						dx0 = 0; dy0 = 0;
						dx1 = 0; dy1 = -1;
						dx2 = -1; dy2 = 0;
						dx3 = -1; dy3 = 1;
					end
				endcase
			end
						
			// L
			3'd4: begin
				case(rotation)
					2'd0: begin
						dx0 = 0; dy0 = 0;
						dx1 = 1; dy1 = 0;
						dx2 = 0; dy2 = -1;
						dx3 = 0; dy3 = -2;
					end
					2'd1: begin
						dx0 = 0; dy0 = 0;
						dx1 = 0; dy1 = 1;
						dx2 = 1; dy2 = 0;
						dx3 = 2; dy3 = 0;
					end
					2'd2: begin
						dx0 = 0; dy0 = 0;
						dx1 = -1; dy1 = 0;
						dx2 = 0; dy2 = 1;
						dx3 = 0; dy3 = 2;
					end
					2'd3: begin
						dx0 = 0; dy0 = 0;
						dx1 = 0; dy1 = -1;
						dx2 = -1; dy2 = 0;
						dx3 = -2; dy3 = 0;
					end
				endcase
			end			
			// J
			3'd5: begin
				case(rotation)
					2'd0: begin
						dx0 = 0; dy0 = 0;
						dx1 = -1; dy1 = 0;
						dx2 = 0; dy2 = -1;
						dx3 = 0; dy3 = -2;
					end
					2'd1: begin
						dx0 = 0; dy0 = 0;
						dx1 = 0; dy1 = -1;
						dx2 = 1; dy2 = 0;
						dx3 = 2; dy3 = 0;
					end
					2'd2: begin
						dx0 = 0; dy0 = 0;
						dx1 = 1; dy1 = 0;
						dx2 = 0; dy2 = 1;
						dx3 = 0; dy3 = 2;
					end
					2'd3: begin
						dx0 = 0; dy0 = 0;
						dx1 = 0; dy1 = 1;
						dx2 = -1; dy2 = 0;
						dx3 = -2; dy3 = 0;
					end
				endcase
			end			
			// T
			3'd6: begin
				case(rotation)
					2'd0: begin
						dx0 = 0; dy0 = 0;
						dx1 = -1; dy1 = 0;
						dx2 = 0; dy2 = 1;
						dx3 = 1; dy3 = 0;
					end
					2'd1: begin
						dx0 = 0; dy0 = 0;
						dx1 = 0; dy1 = -1;
						dx2 = -1; dy2 = 0;
						dx3 = 0; dy3 = 1;
					end
					2'd2: begin
						dx0 = 0; dy0 = 0;
						dx1 = 1; dy1 = 0;
						dx2 = 0; dy2 = -1;
						dx3 = -1; dy3 = 0;
					end
					2'd3: begin
						dx0 = 0; dy0 = 0;
						dx1 = 0; dy1 = 1;
						dx2 = 1; dy2 = 0;
						dx3 = 0; dy3 = -1;
					end
				endcase
			end
			
		endcase
	end
endmodule
