/*
control singal are 
one bit spawn to sngal spawning of new block at the top cetner
one bit calc to calculate the potential coordinates of anchjor block based on user input of gravity
one bit load_block to load the block_index to 0
one bit incr_i to increment the block index
one bit move to singal locking in the new move in place

status signals are 
one bit start to signal when the user presses a button or when the gravity tick happens
one bit down to signal when the movement of the block is going down
one bit index_eq_3 to singal when its done checking all 4 blocks in a piece
one bit game_over_flag to signal when the game should be fished

inputs are
one bit gravity_tick to signal the block moving down due to gravity
one bit btn_left from the pulsed key key 3
one bit btn_right from the pulsed key key 2
one bit btn_rotate from the pulsed key key 1
one bit btn_down from the pulsed key key 0

outputs are 5 bit curr_x which is the x coordinate of the anchor block thatis moving, 
test_x which is the potential coordinate of the anchor block
6 bit curr_y which is the y coordinate of the anchor block thats moving, 
test_y which is the potential coordinate of the anchor block
3 bit curr_shape that holds the current shape of the block
2 bit curr_rot that had the current rotation amount of the block
and test_rot that has the potential rotaiton of the block
8 bit ram_addr_a that hold the address of the ram
3 bit ram_data_in that hoild that color/shape of the block

*/
module game_control_datapath(clk, reset, start, down, index_eq_3, spawn, calc, move, load_block, incr_i,
										gravity_tick, btn_left, btn_right, btn_down, btn_rotate, curr_x, test_x, test_y,
										curr_y, curr_shape, curr_rot, test_rot, ram_addr_a, ram_data_in, game_over_flag);

	input logic clk, reset;
	input logic spawn, calc, move, load_block, incr_i;
	input logic gravity_tick, btn_left, btn_right, btn_down, btn_rotate;


	output logic start, down, index_eq_3, game_over_flag;

	output logic signed [4:0] curr_x, test_x;
	output logic signed [5:0] curr_y, test_y;

	output logic [2:0] curr_shape;
	output logic [1:0] curr_rot, test_rot;

	output logic [7:0] ram_addr_a;
	output logic [2:0] ram_data_in;
	
	// internal logic
	// used to store random shape
	logic [2:0] next_shape;
	// call lfsr 
	lfsr rands (.clk(clk),.reset(reset), .random_shape(next_shape));
	
	// start should be when gravity tick is true or user presses buttons
	assign start = (gravity_tick || btn_left || btn_right || btn_down || btn_rotate);
	
	// math_x and y holds the anchor potential based on inputs
	logic signed [4:0] math_x;
	logic signed [5:0] math_y;
	logic [1:0] math_rot;
	
	// calculate potential coordiantes based on user input or gravity tick
	always_comb begin
		math_x = curr_x;
		math_y = curr_y;
		math_rot = curr_rot;
		
		if (gravity_tick || btn_down) math_y = curr_y + 1; // incrment y if we're going down
		else if (btn_left) math_x = curr_x - 1; // subtract one if were going left
		else if (btn_right) math_x = curr_x + 1; // add one if we are going right
		else if (btn_rotate) math_rot = curr_rot + 1'b1; // increase rotate if we are rotating
	end

	assign down = (test_y > curr_y); // if the test_y is greater than the previous y coordinate that means the block is going down
	assign game_over_flag = (curr_y <= 6'sd1); // game over when the y value is 1 since even the smallest I block would make it game over
	
	
	always_ff @(posedge clk) begin
		if (spawn) begin // if spawn is true set teh coordinates to the center top of game frame 
			curr_x <= 5'sd4;
			curr_y <= 6'sd0;
			curr_rot <= 2'd0;
			curr_shape <= next_shape; // and shape should be random
		end
		else begin
			if (calc) begin // when calc signal true set math x y rot to test x y rot 
				test_x <= math_x;
				test_y <= math_y;
				test_rot <= math_rot;
			end
			if (move) begin // if move is true lock the test coordinates and rotation into placve of current one
				curr_x <= test_x;
				curr_y <= test_y;
				curr_rot <= test_rot;
			end
		end
	end
	
	// used to keep track f which block we're looking at
	logic [1:0] block_index;
	// logic used for shape look up
	logic signed [3:0] dx0, dy0, dx1, dy1, dx2, dy2, dx3, dy3;
	logic signed [3:0] lock_dx, lock_dy;
	
	// coordinates of the blocks in tetris piece
	logic signed [5:0] lock_target_x;
	logic signed [6:0] lock_target_y;
	
	// call shape look up
	shape_lookup sl (.shape(curr_shape), .rotation(curr_rot),
						  .dx0(dx0), .dy0(dy0), .dx1(dx1), .dy1(dy1),
						  .dx2(dx2), .dy2(dy2), .dx3(dx3), .dy3(dy3));
						  
	// set dx and dy based on what block we're currently looking at
	always_comb begin
		case (block_index)
			2'd0: begin lock_dx = dx0; lock_dy = dy0; end
			2'd1: begin lock_dx = dx1; lock_dy = dy1; end
			2'd2: begin lock_dx = dx2; lock_dy = dy2; end
			2'd3: begin lock_dx = dx3; lock_dy = dy3; end
		endcase
	end
	
	
	always_ff @(posedge clk) begin
		if (load_block) block_index <= 2'd0; // when load block is true set teh block index to 0
		else if (incr_i) block_index <= block_index + 1'b1; // when incr_i is truew increment the block index
	end

	assign index_eq_3 = (block_index == 2'd3); // index_eq_3 is true when block index is 3

	assign lock_target_x = curr_x + lock_dx; // find the actrual coordinate of the different blocks in tetris piece
	assign lock_target_y = curr_y + lock_dy;
	
	// if the block is somehow out of fram set it to 0
	logic [6:0] safe_lock_y;
	assign safe_lock_y = (lock_target_y < 0) ? 7'd0 : lock_target_y;
	
	// calculate the address in the ram from the coordinates of the blocks
	assign ram_addr_a = (safe_lock_y * 10) + lock_target_x[3:0];
	assign ram_data_in = curr_shape; // save the shape and color of block in the ram

endmodule