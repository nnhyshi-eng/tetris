// This module tests the clear_line datapath module. It goes through cases such as incrementing and decrementing rows and columns,
//resetting rows and columns, shifting rows with data and clearing a row.
module clear_line_datapath_tb();
	logic clk;
   logic incr_row, reset_col, incr_col, load_s, decr_shift, reset_row;
   logic [1:0] addr_sel;
   logic [2:0] data_out;

   logic empty, row_eq_0, col_eq_9, shift_row_eq_1;
   logic [7:0] addr;
   logic [2:0] data_in;

   clear_line_datapath dut4 (.*);

   initial begin
		clk <= 0;
      forever #10 clk <= ~clk;
    end

    initial begin
		// start set things to inital state
      incr_row <= 0; reset_col <= 0; incr_col <= 0;
      load_s <= 0; decr_shift <= 0; reset_row <= 0;
      addr_sel <= 2'd0; data_out <= 3'd0;
      repeat(2) @(posedge clk);

		// reset and initialize
		// current row at 19 and current col is at 0
		// address should be 190
		// addr_sel should be 0
      reset_row <= 1; reset_col <= 1; @(posedge clk);
      reset_row <= 0; reset_col <= 0; @(posedge clk);

		// test empty flag
      data_out <= 3'd3; @(posedge clk); // not empty
      data_out <= 3'd7; @(posedge clk); // empty
      data_out <= 3'd2; @(posedge clk); // not empty

		// count the column and check col_eq_9
		// watch curr col increase and col_eq_9 is true on last increment of col
      repeat(9) begin
			incr_col <= 1; @(posedge clk);
         incr_col <= 0; @(posedge clk);
      end

		// if reset column and increment col are on at the same time reset should be used
		// curr col should be at 0
      reset_col <= 1; incr_col <= 1; @(posedge clk);
      reset_col <= 0; incr_col <= 0; @(posedge clk);

		// count the rows until max
		// row_eq_0 should be true at the 19th increment
      repeat(19) begin
			incr_row <= 1; @(posedge clk);
         incr_row <= 0; @(posedge clk);
      end

      // reset row for next test
      reset_row <= 1; @(posedge clk);
      reset_row <= 0; @(posedge clk);

		// increment row up to 15
      repeat(4) begin
			incr_row <= 1; @(posedge clk);
			incr_row <= 0; @(posedge clk);
		end

		// when we load_s the shift row should be at 15
      load_s <= 1; @(posedge clk);
		load_s <= 0; @(posedge clk);


		// decrement the shift row and at the end shift_row_eq_1 should be true
      repeat(14) begin
			decr_shift <= 1; @(posedge clk);
         decr_shift <= 0; @(posedge clk);
      end

		// set current row to 10 and current column to 5 shift row to 10
      reset_row <= 1; reset_col <= 1; @(posedge clk);
      reset_row <= 0; reset_col <= 0;
      repeat(9) begin
			incr_row <= 1; @(posedge clk);
			incr_row <= 0;
		end
      repeat(5) begin
			incr_col <= 1; @(posedge clk);
			incr_col <= 0;
		end
		load_s <= 1; @(posedge clk); load_s = 0;
      data_out <= 3'd4; // orange block

		// address should be 105 since we are just reading the current coordinate
		// data in is 4
      addr_sel <= 2'd0; @(posedge clk);

		// read from the row above
		// address should be 95, data in should be 4
      addr_sel <= 2'd1; @(posedge clk);

		// address should be 105
		// data in should be 4
		// should be writing to current address
		addr_sel <= 2'd2; @(posedge clk);

		// clear the top row
		// address should be 5 since its at the top
		// data in should be 7 since we want to clear it
		addr_sel <= 2'd3; @(posedge clk);

      $stop;
    end
endmodule