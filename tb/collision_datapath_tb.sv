// In this testbench we test the collision datapath module. We test collisions of a tetris block
// onto the left wall, right wall, bottom, bottom left corner, bottom right corner, a pre-existing
// block, top left corner, off the game frame, and incrementing through all four blocks of the tetri block.

module collision_datapath_tb();
	logic clk;
   logic signed [4:0] test_x;
   logic signed [5:0] test_y;
   logic [2:0] shape, data_out;
   logic [1:0] rotation;
   logic load, calc, incr_index;

   logic hit_bound, is_empty, index_eq_3;
   logic [7:0] addr;

   collision_datapath dut_col (.*);

   initial begin
		clk = 0;
      forever #10 clk = ~clk;
   end

   initial begin
    // Reset and initialize all variables to zero, and data_out to 3'd7 (draw black)
		test_x <= 0; test_y <= 0; shape <= 0; rotation <= 0; data_out <= 3'd7;
      load <= 0; calc <= 0; incr_index <= 0; repeat(2) @(posedge clk);

      // load the anchor block
      load <= 1; @(posedge clk);
		load <= 0;

      // in the middle
      // hit bound should be false, is_empty should be true
      test_x <= 5'sd5; test_y <= 6'sd10; data_out <= 3'd7;
      calc <= 1; @(posedge clk);
		calc <= 0; @(posedge clk);

      // hit the left wall
      // hit bound should be true and is empty is also true
      test_x <= -5'sd2; test_y <= 6'sd10; data_out <= 3'd7;
      calc <= 1; @(posedge clk);
		calc <= 0; @(posedge clk);

      // hit the right wall
      // hit bound should be true, is empty is also true
      test_x <= 5'sd11; test_y <= 6'sd10; data_out <= 3'd7;
      calc <= 1; @(posedge clk);
		calc <= 0; @(posedge clk);

      // hit the floor
      // hit _bound is 1 and is empty is true
      test_x <= 5'sd5; test_y <= 6'sd21; data_out <= 3'd7;
      calc <= 1; @(posedge clk);
		calc <= 0; @(posedge clk);

      // hit the bottom left corner when x < 0 and Y> 19
      // hit bound is true and is empty is true
      test_x <= -5'sd2; test_y <= 6'sd21; data_out <= 3'd7;
      calc <= 1; @(posedge clk);
		calc <= 0; @(posedge clk);

      // bottom right corner x>9 and y> 19
      // hit bound is true nd is empty is true
      test_x <= 5'sd11; test_y <= 6'sd21; data_out <= 3'd7;
      calc <= 1; @(posedge clk);
		calc <= 0; @(posedge clk);

      // hit a block in that coordinate
      // hit bound is true but is empty is false
      test_x <= 5'sd5; test_y <= 6'sd10; data_out <= 3'd3; // red block in that position
      calc <= 1; @(posedge clk);
		calc <= 0; @(posedge clk);

		// y > 0 so piece is off the screen
		// hit bound should be 0 and is empty is true, addr should be the top row
		// If a piece were to spawn outside of the frame it wouldn't collide with anything
		// and would not give real data for the ram
      test_x <= 5'sd5; test_y <= -6'sd2; data_out <= 3'd2;
      calc <= 1; @(posedge clk); calc <= 0; @(posedge clk);

		// top left corner y < 0 and x < 0
		// hit bound is true and is empty is also true since there would be nothing after the ceiling in terms of blocks
      test_x <= -5'sd2; test_y <= -6'sd2; data_out <= 3'd7;
      calc <= 1; @(posedge clk); calc <= 0; @(posedge clk);

		// Test incrementing over all 4 blocks in a piece
		// index_eq_3 should be true after thae last incr_index
      incr_index <= 1; @(posedge clk);
		incr_index <= 0; @(posedge clk); // index 1
      incr_index <= 1; @(posedge clk);
		incr_index <= 0; @(posedge clk); // index 2
      incr_index <= 1; @(posedge clk);
		incr_index <= 0; @(posedge clk); // index 3

      $stop;
    end
endmodule