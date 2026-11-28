/*
draw module is used to draw data that is stored inside the ram every one block is 16 bits by 16 bits since we can divide easier -> shift by 4
This module outputs the color that is needed for each x and y corrdinate in pixels
inputs are 10 bit vga_x and vga_y from the vga driver which constantly moves
one bit video on to signal the vga is "turned on"
5 bit curr_x that is from the game_controller ( the current block that is being moved x coordinate)
6 bit curr_y that is from the game controller (the current block that is being moved y coordiante) 
3 bit current shape of current block that is being moved so that is can figure out the outptu colot
2 bit curr_rotation so taht is can figure out where the blocks are in terms of anchor
3 bit ram_data_out from RAM this is for the blocks that are still are already locked inplace
one bit show_game_over to signal filling the board to red
one bit show_win to signal filling the board to green

outputs are 8 bit vga_color which is iused to store all the rgb values in one bus, 8 bit ram_addr that is used for the inptut intot he RAM
*/
module draw (vga_x, vga_y, video_on, curr_x, curr_y, curr_shape, curr_rot, ram_data_out, ram_addr, vga_color, show_game_over, show_win);

	input logic [9:0] vga_x, vga_y;
	input logic video_on; 
    
	input logic signed [4:0] curr_x; 
	input logic signed [5:0] curr_y;
    
	input logic [2:0] curr_shape; 
	input logic [1:0] curr_rot; 
	input logic [2:0] ram_data_out; 
	output logic [7:0] ram_addr; 
	output logic [7:0] vga_color; 
	input logic show_game_over; 
	input logic show_win;
	// internal logic used in module
	logic in_board, is_frame; // in board check if currennt x and y coordinates of vga are in bounds of the game bounds
									// is frame is used to check if the current x and y vga coordiantes are where the white boarder is supposed to be
	// grind x and y are used to keep track of where in the block grid the vga coordinates cyurrently are
	logic signed [4:0] grid_x;
	logic signed [5:0] grid_y;
	
	// in board is to check if vga coordiantes in the game bounds
	assign in_board = (vga_x >= 240) && (vga_x < 400) && (vga_y >= 80) && (vga_y < 400);
	//is frame is to check if the vga coordinates are where the gram is supposed to be
	assign is_frame = (vga_x >= 236) && (vga_x < 404) && (vga_y >= 76) && (vga_y < 404) && ~in_board;
	
	// grid x and y is used for where in the block grid the cuent vga coordiantes are
	// since one block is 16 pizels we can just shift the number by 4 and subtract the pixels that are on the left side and also top
	// so that zeros starts at the left top corner
	assign grid_x = $signed({1'b0, (vga_x - 10'd240) >> 4});
	assign grid_y = $signed({1'b0, (vga_y - 10'd80)  >> 4});
	// get the color for that coordiante from the ram using the addres
	assign ram_addr = (grid_y * 10) + grid_x;

	// logic used to store the dx an dy for the dcurrent shape to write correct color to vga display
	logic signed [3:0] dx0, dy0, dx1, dy1, dx2, dy2, dx3, dy3;
	logic is_active_block;
	
	// gets the different dx and dy for that block
	shape_lookup sl (.shape(curr_shape), .rotation(curr_rot),.dx0(dx0), .dy0(dy0), .dx1(dx1), .dy1(dy1),.dx2(dx2), .dy2(dy2), .dx3(dx3), .dy3(dy3));

	// figures out which block of that shape the vga coordiantes are looking at
	always_comb begin
		is_active_block = 1'b0;
		if ((grid_x == curr_x + dx0) && (grid_y == curr_y + dy0)) is_active_block = 1'b1;
		if ((grid_x == curr_x + dx1) && (grid_y == curr_y + dy1)) is_active_block = 1'b1;
		if ((grid_x == curr_x + dx2) && (grid_y == curr_y + dy2)) is_active_block = 1'b1;
		if ((grid_x == curr_x + dx3) && (grid_y == curr_y + dy3)) is_active_block = 1'b1;
	end
	
	
	logic [2:0] color; // used to get the color for that shape
	logic [7:0] mapped_color; // rgb values for shape

	always_comb begin
		if (is_active_block) color = curr_shape; // if the place we are loloking has has a mvoing block the current color should be the current shape
		else color = ram_data_out; //if there is no block then we set the color to the color we get out from the RAM
	end

	always_comb begin
		case (color)
			3'd0: mapped_color = 8'b11111100; // yellow for O 
			3'd1: mapped_color = 8'b00011111; // cyan for I 
			3'd2: mapped_color = 8'b00011100; // green for s 
			3'd3: mapped_color = 8'b11100000; // red for Z
			3'd4: mapped_color = 8'b11110000; // orange for L
			3'd5: mapped_color = 8'b00000011; // blue forJ
			3'd6: mapped_color = 8'b10000011; // purple for T
			default: mapped_color = 8'b00000000; // 7 is empty
		endcase
	end
	
	
	always_comb begin
		if (~video_on) begin
			vga_color = 8'b00000000; // if video isn't on make color black 
		end
		else if (is_frame) begin
			vga_color = 8'b11111111; // if the current coordinates are in the fram make color white
		end
		else if (in_board) begin
			if (show_win) begin
                vga_color = 8'b00011100; // if game win make board green 
         end
			else if (show_game_over) begin
				vga_color = 8'b11100000; // if its game over make game board red
			end
			else if (is_active_block) begin
				vga_color = mapped_color; // set color to current mapped color
			end
			else if (ram_data_out != 3'd7) begin 
				vga_color = mapped_color; // if the ram output is not empty then we set it to the already given color fom RAM
			end
			else begin
				vga_color = 8'b00000000; // if it is 7 set it to be black
			end
		end
		else begin
			vga_color = 8'b00000000; // if its not on the board set it to black
		end
	end

endmodule 
