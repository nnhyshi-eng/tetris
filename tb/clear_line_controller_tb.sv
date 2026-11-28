// This is the testbench module for clear_line controller. In this testbench we tested FSM and its
// state changes. We checked the process of filding an empty row, full row, shifting
// a line, shifting lines until it reaches the top of the screen, and clearing a line.
// We also testing the ceiling case where we are clearing the top-most row. At the end,
// we also check that the done output is high unless the start is not pressed.
module clear_line_controller_tb();
	logic clk, reset, start;
   logic empty, row_eq_0, col_eq_9, shift_row_eq_1;

   logic done, ram_we, incr_row, reset_col, incr_col;
   logic load_s, decr_shift, reset_row, score_tick;
   logic [1:0] addr_sel;

   clear_line_controller dut5 (.*);


   initial begin
		clk <= 0;
      forever #10 clk <= ~clk;
   end

   initial begin
		// reset the system and initialize all variables to zero
      reset <= 1; start <= 0;
      empty <= 0; row_eq_0 <= 0; col_eq_9 <= 0; shift_row_eq_1 <= 0; repeat(2) @(posedge clk);
      reset <= 0; @(posedge clk);

		// ps goes from s_idle to s_check_rd
      start <= 1; @(posedge clk);

		// looking for an empty row
		// ps goes from s_eval to s_check_rd, incr_row is true
      wait(dut5.ps == dut5.s_eval);
      empty <= 1; row_eq_0 <= 0; @(posedge clk);

		// Finds a fully filled row
		// s_eval back to s_check_rd incr_col is true
      wait(dut5.ps == dut5.s_eval);
      empty <= 0; col_eq_9 <= 0; @(posedge clk);

		// s_eval -> s_shift_rd (signaling to clear a line)
      wait(dut5.ps == dut5.s_eval);
      empty <= 0; col_eq_9 <= 1; row_eq_0 <= 0; @(posedge clk);

		// Shifting loop portion of the asmd chart
    // s_shift_rd -> s_shift_wait -> s_shift_wr
      @(posedge clk);
      @(posedge clk);

		// goes back to s_shift_rd
		// since all columns aren't shifted in that column yet
      col_eq_9 <= 0; @(posedge clk);

		// goes back to s_shift_wr
      repeat(2) @(posedge clk);

		// end of the column so go back to s_shift_rd
      col_eq_9 <= 1; shift_row_eq_1 <= 0; @(posedge clk);

      repeat(2) @(posedge clk); @(posedge clk);

		// final shift of the row and col goes to s_clear
      col_eq_9 <= 1; shift_row_eq_1 <= 1; @(posedge clk);

		// s_clear -> s_clear_wr
		@(posedge clk);
      // needs to go through all columns in the row
		// cycles back to s_clear
      col_eq_9 <= 0; @(posedge clk);

      @(posedge clk); // to s_clear_wr
      col_eq_9 <= 1; @(posedge clk); // done clearing top row so goes to s_check_rd

		// check the ceiling edge case
		// s_eval -> s_clear
      wait(dut5.ps == dut5.s_eval);
      empty <= 0; col_eq_9 <= 1; row_eq_0 <= 1; @(posedge clk);

      // goes back to s_check_read
      @(posedge clk); col_eq_9 <= 1; @(posedge clk);

		// ps goes to s_done
		// done output is high
		// makes sure that s_done isn't exited until start is not pressed
      wait(dut5.ps == dut5.s_eval);
      empty <= 1; row_eq_0 <= 1; repeat(2) @(posedge clk);

		// release start, back to -> s_idle
      start <= 0; repeat(2) @(posedge clk);

      $stop;
    end
endmodule