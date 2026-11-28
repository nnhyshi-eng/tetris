/*
top level collision module used to detect collision between blocks, bottom, and edges
inputs are one bit clk, one bit reset, one bit start_check used for signal the start of the collsion check this isfrom the game_control
5 bit test_x which is the potential x coordinates of where the block can go, 6 bit test_y which is the potential y coordinates of wehre the block can go
3 bit shape and data out that is from the RAM
2 bit rotation to find how the block is oriented to check for collision
outputs are one bit done used to singal the end of the check, one bit hit to singal is the block hit anything including walls, blocks, etc
also a 8 bit address used for the address in the RAM

*/
module collision(clk, reset, done, hit, test_x, test_y, shape, data_out, rotation, addr, start_check);
	input logic clk, reset;
	input logic start_check;
	// internal control and status singals
   logic hit_bound, is_empty, index_eq_3;
   logic load, calc, incr_index;
   output logic done, hit;
	output logic [7:0] addr;
	
	input logic signed [4:0] test_x;
	input logic signed [5:0] test_y;
	input logic [2:0] shape, data_out;
	input logic [1:0] rotation;
	
	// calls both control and datapath of collision
	collision_control cc (.*);
	collision_datapath cd (.*);
	
endmodule 