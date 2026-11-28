/*
datapath portion of collision control

status singals  outputted are one bit hit_bound to singal whether a block hit a boundary of the game,
one bit is_empty to singal that the current coordinate is empty,
one bit index_eq_3 to signal iif the fsm finished looping through all 4 blocks of the tetris piece

control signals inputted are one bit load to block index to equal 0
one bit calc to singal the calculation of the potential coordinates inside the block grid
one bit incr_index to singal incrementing the block index

inputs are one bit clk, 5 bit test_x that holds the potential x coordinates of anchjor block
6 bit test_x which holds the potential y coordiantes
3 bit shape or block and 3 bit data_out from the RAM
2 bit roation amount of current block

outputs are 8 bit address that is used for the ram
*/
module collision_datapath(clk, test_x, test_y, shape, rotation, data_out, load, calc, incr_index, hit_bound, index_eq_3, addr, is_empty);
	input logic clk;
    
	input logic signed [4:0] test_x;
	input logic signed [5:0] test_y;
    
	input logic [2:0] shape, data_out;
	input logic [1:0] rotation;
	
	input logic load, calc, incr_index;
	output logic hit_bound, is_empty, index_eq_3;
	output logic [7:0] addr;
	
	// interal logic used 
	logic [1:0] block_index; // tells which block configuration this is
   
	// coordinates of the different blocks
   logic signed [5:0] target_x;
   logic signed [6:0] target_y;
	
	// logic to hold output from shape look up
	logic signed [3:0] dx0, dy0, dx1, dy1, dx2, dy2, dx3, dy3;
	// dx an dy of the block that we are looking at
   logic signed [3:0] curr_dx, curr_dy;
	
	// call shape look up to fill the above logic
	shape_lookup sl (.*);
	
	// based on the current block we are looking at assign current dx and dy
	always_comb begin
		case (block_index)
			2'd0: begin curr_dx = dx0; curr_dy = dy0; end
            2'd1: begin curr_dx = dx1; curr_dy = dy1; end
            2'd2: begin curr_dx = dx2; curr_dy = dy2; end
            2'd3: begin curr_dx = dx3; curr_dy = dy3; end
      endcase
    end 
	
	
	always_ff @(posedge clk) begin
		if (load) block_index <= 2'd0; // if load signal is true load o nto block index
        else if (incr_index) block_index <= block_index + 1'b1;// if incr_index is true increment the block index   
		if (calc) begin // if calc singal is true calculate the target x and y with the current offset of the block
			target_x <= test_x + curr_dx;
			target_y <= test_y + curr_dy;
		end
    end
	
	
	// assign the status signals
	assign is_empty = (target_y < 0) || (data_out == 3'd7); // empty when the y values are above the tpo game frame or data from ram is 7(empty)
	assign hit_bound = (target_x < 0) || (target_x > 9) || (target_y > 19); // hit bound when hit any of th ebounds of game frame not incluing top
   assign index_eq_3 = (block_index == 2'd3); // true when block index is 3 
	 
	logic [6:0] aux_addr; // aux address to store y coordinate
   assign aux_addr = (target_y < 0) ? 7'd0 : target_y[6:0]; // if the target y is above the game frame then set it ot 0
	assign addr = (aux_addr * 10) + target_x[3:0]; // calculation of address to make 2d coordiante into 1d address for RAM
	 
endmodule