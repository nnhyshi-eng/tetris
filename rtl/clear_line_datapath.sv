/*
datapath for clear_line algorithim this is used to clear a full line in the tetris game
inputs are one bit clk
output satus signals are 
one bit empty to singal when the row, col that we are looking at right now is saved as 7(empty) in RAM
one bit row_eq_0 singal when the current row is equal to 0 when the row has reached the top 
one bit col_eq_9 signal when the current column is at the right most position
one bit shift_row_eq_1 singal when the shifting row is equal to 1
the input controls singlas are 
one bit incr_row to singal to increment a row
one bit reset_col to singal to set the current column back to 0 or the left hand side
one bit incr_col to signal increment the column (move to the right_ 
one bit load_s to signal load the current row into the curent shift row 
one bit decr_shift to signal the shift row to decrease the shift row
one bit reset_row to reset the current row back to the bottom or at line 19
input 2 bit addr_sel to find which address to output based on the select more on this below
3 bit output data_out to hold the output data from the RAM (color of coordinate)
8 bt outoput addr to use in the RAM inoput (used to either read, write, or read on row above)
3 bit output data_in to hold the new color of that coordinate that is going to be used in the RAM
*/
module clear_line_datapath (clk, empty, row_eq_0, col_eq_9, shift_row_eq_1, incr_row, reset_col, incr_col, load_s, decr_shift, reset_row, addr, data_out, data_in, addr_sel);
	input logic clk;
	output logic empty, row_eq_0, col_eq_9, shift_row_eq_1;
	input logic incr_row, reset_col, incr_col, load_s, decr_shift, reset_row;
	input logic [1:0] addr_sel;
	output logic [7:0] addr;
	input logic [2:0] data_out;
	output logic [2:0] data_in;
	
	// internal logic used in the module
	logic [4:0] curr_row, shift_row; // used to keep track of rows checked, shift row keeps track of rows that we shifted
	logic [3:0] curr_col; // used to keep track of current column
	
	
	always_ff @(posedge clk) begin
		if(reset_row) curr_row <= 19; // set the row back to the bottom when reset_row is true
		else if (incr_row) curr_row <= curr_row - 1; // if incr_row is true we increase the row by subtracting by 1 (going up)
		if(reset_col) curr_col <= 0; // if reset_col reset the column to the left most side to 0
		else if (incr_col) curr_col <= curr_col + 1; // if incr_col move the column to the right add 1
		if(load_s) shift_row <= curr_row; // if load_s take the current row and set it to the shift row
		else if(decr_shift) shift_row <= shift_row - 1; // if decr_shift is true decrease the row by subtracting one (thisi sonly used as num)
	end
	
	// set the status signals
	assign empty = (data_out == 3'd7); // in ram 7 is considered empty
	assign row_eq_0 = (curr_row == 5'd0); // when the row equals 0
	assign col_eq_9 = (curr_col == 4'd9); // when column equals 9 
	assign shift_row_eq_1 = (shift_row == 5'd1); // when shift row equals row
	
	
	// if the controller says to clear the top row then set the data in to 7 (clear) 
	// if it isn't being cleared then set the data in to the data that we got from rev row
	assign data_in = (addr_sel == 2'd3) ? 3'd7 : data_out;
	
	// addr = 0 is regular looking through ram
	// addr = 1 is checking the row above
	// addr = 2 is write to current row
	// addr = 3 is write 7 to clear top level
   always_comb begin
		case (addr_sel)
			2'd0: addr = (curr_row * 10) + curr_col;           
         2'd1: addr = ((shift_row - 1) * 10) + curr_col;    
         2'd2: addr = (shift_row * 10) + curr_col;          
         2'd3: addr = curr_col;                             
         default: addr = 8'd0;
      endcase
	end
endmodule 