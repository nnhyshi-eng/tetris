/*
clear_line_controller module is used as the fsm controller for the line clearning module when a line is full
inputs are one bit clk, one bit reset, one bit start to signal the start of the system
input satus signals are 
one bit empty to singal when the row, col that we are looking at right now is saved as 7(empty) in RAM
one bit row_eq_0 singal when the current row is equal to 0 when the row has reached the top 
one bit col_eq_9 signal when the current column is at the right most position
one bit shift_row_eq_1 singal when the shifting row is equal to 1
the output controls singlas are 
one bit incr_row to singal to increment a row
one bit reset_col to singal to set the current column back to 0 or the left hand side
one bit incr_col to signal increment the column (move to the right_ 
one bit load_s to signal load the current row into the curent shift row 
one bit decr_shift to signal the shift row to decrease the shift row
one bit reset_row to reset the current row back to the bottom or at line 19
addtitional outputs are one bit ram_we to enable the writing in the RAM,
one bit score_tick used to singal the increase in score
two bit addr_sel to show what type of thing we are using the RAM for (reading, writing, reading one row up)

*/
module clear_line_controller(clk, reset, start, empty, row_eq_0, col_eq_9, shift_row_eq_1, done, ram_we, incr_row, reset_col, incr_col, load_s, decr_shift, reset_row, 
									  addr_sel, score_tick);

	input logic clk, reset, start;
	input logic empty, row_eq_0, col_eq_9, shift_row_eq_1;
	output logic done, ram_we, incr_row, reset_col, incr_col, load_s, decr_shift, reset_row, score_tick;
   output logic [1:0] addr_sel;
	
	/*
	the states used are
	s_idle to wait for the start signal given from the game_controller
	s_check_rd to start checking the rows from the bottom
	s_check_wr is used for waiting for the ram output (color to see if its empty)
	s_eval is used to check i the current position is empty and if it isn't then we move up to the next row
	if it is empty we check the all of the columns in the row (if it isn't empty we loop back to s_read ) and trasition if every column is full and if we are at the top row 
	we transition to s_clear if we aren't in the top row we move to shift read
	in s_eval if the row is 0 and the coordinate is empty then we go to s_done
	s_shift_rd is used to shift the blocks down when there is a full row not at the top
	this transitions to s_shift_wait to wait for the RAm to get the rpevious row colors
	from s_shift_wait we transition to s_shift_wr where we wrtie new values into the current coloumn that we are going to erase
	we do that for all 10 spaces of columns and however may shift columns we have minus 1
	then we go to s_clear to clear the row at the top that we are going to shift we do that for all 10 column coordiantes 
	After going into s_clear_wr we go back to s_read to check for any remaning full rows after we shifted everything down
	*/
   enum logic [3:0] {s_idle, s_check_rd, s_check_wr, s_eval, s_shift_rd, s_shift_wait, s_shift_wr, s_clear, s_clear_wr, s_done} ps, ns;
	
	//combinational logic used to move between states as shown in the ASMD chart int he lab report
   always_comb begin
		case(ps)
			s_idle: ns = start ? s_check_rd : s_idle;
         s_check_rd: ns = s_check_wr;
         s_check_wr: ns = s_eval;
         s_eval: begin
				if (empty) ns = row_eq_0 ? s_done : s_check_rd;
            else if (col_eq_9) ns = row_eq_0 ? s_clear : s_shift_rd;
            else ns = s_check_rd;
         end
         s_shift_rd: ns = s_shift_wait;
			s_shift_wait: ns = s_shift_wr;
         s_shift_wr: begin
				if (col_eq_9) ns = shift_row_eq_1 ? s_clear : s_shift_rd;
            else ns = s_shift_rd;
         end
         s_clear: ns = s_clear_wr;
         s_clear_wr: ns = col_eq_9 ? s_check_rd : s_clear;
         s_done: ns = start ? s_done : s_idle; 
		endcase
    end
	 
	 // sync reset
    always_ff @(posedge clk) begin
        if (reset) ps <= s_idle;
        else ps <= ns;
    end
	 
	 // assign control singals that can be seen in th ASMD chart in lab report
    assign done = (ps == s_done);
    assign ram_we = (ps == s_shift_wr) || (ps == s_clear);
    assign reset_row = (ps == s_idle);
    assign incr_row = (ps == s_eval) && empty && ~row_eq_0;
    assign incr_col = ((ps == s_eval) && ~empty && ~col_eq_9) ||((ps == s_shift_wr) && ~col_eq_9) ||((ps == s_clear_wr) && ~col_eq_9);
    assign score_tick = (ps == s_eval) && ~empty && col_eq_9;

    assign reset_col = ((ps == s_eval) && empty) ||((ps == s_eval) && ~empty && col_eq_9) ||((ps == s_shift_wr) && col_eq_9) ||((ps == s_clear_wr) && col_eq_9) || (ps == s_idle);
    assign load_s = (ps == s_eval) && ~empty && col_eq_9;
    assign decr_shift = (ps == s_shift_wr) && col_eq_9;
	 
	 // sets the different addr selects based on current state 
	 // 0 means its just reading through ram
	 // 1 is for reading the row above
	 // 2 is for writing to current row
	 // 3 is for clearing the row
    always_comb begin
        if (ps == s_shift_rd || ps == s_shift_wait) addr_sel = 2'd1;
        else if (ps == s_shift_wr) addr_sel = 2'd2;
        else if (ps == s_clear || ps == s_clear_wr) addr_sel = 2'd3;
        else addr_sel = 2'd0;
    end
endmodule 