module game_control_datapath_tb();
   logic clk, reset;
   logic spawn, calc, move, load_block, incr_i;
   logic gravity_tick, btn_left, btn_right, btn_down, btn_up, btn_rotate;
    
   logic start, down, index_eq_3, game_over_flag;
   logic signed [4:0] curr_x, test_x;
   logic signed [5:0] curr_y, test_y;
   logic [2:0] curr_shape;
   logic [1:0] curr_rot, test_rot;
   logic [7:0] ram_addr_a;
   logic [2:0] ram_data_in;

   game_control_datapath dut_dp (.*);

	initial begin
		clk = 0;
      forever #10 clk = ~clk;
   end

   initial begin
		// start the system
      reset <= 1; spawn <= 0; calc <= 0; move <= 0; load_block <= 0; incr_i <= 0;
      gravity_tick <= 0; btn_left <= 0; btn_right <= 0; btn_down <= 0; btn_up <= 0; btn_rotate <= 0; repeat(2) @(posedge clk);
      reset <= 0; @(posedge clk);

      //spawn a tetris piece
      // curr_x should be 4, curr_y is 0, game over flag is 1 since its touching the ceiling but shouldn't do anything cuz not in
		// game over state
      spawn <= 1; @(posedge clk); spawn <= 0; @(posedge clk);

      // move right
      // test_x is 5, curr_x is 5 
      btn_right <= 1; calc <= 1; @(posedge clk);
      btn_right <= 0; calc <= 0;
      move <= 1; @(posedge clk); move <= 0; @(posedge clk);

      // move left
		// test_x is 4, curr_x is 4
      btn_left <= 1; calc <= 1; @(posedge clk);
      btn_left <= 0; calc <= 0;move <= 1; @(posedge clk); 
		move <= 0; @(posedge clk);

      // move down from gravity
      //  test_y is 1, curr_y is 1, down output is 1
      gravity_tick <= 1; calc <= 1; @(posedge clk);
      gravity_tick <= 0; calc <= 0; move <= 1; @(posedge clk); 
		move <= 0; @(posedge clk);

      // move down from gravity
      // test_y is 2, curr_y is 2, down is true
      btn_down <= 1; calc <= 1; @(posedge clk);
      btn_down <= 0; calc <= 0;
      move <= 1; @(posedge clk); 
		move <= 0; @(posedge clk);

      // rotation
      // test_rot is 1, curr_rot is 1 
      btn_rotate <= 1; calc <= 1; @(posedge clk);
      btn_rotate <= 0; calc <= 0;
      move <= 1; @(posedge clk); 
		move <= 0; @(posedge clk);

      // gravity down, rotate, right
      // test_y is 3, test_x is 5, test_rot is 2
      gravity_tick <= 1; btn_right <= 1; btn_rotate <= 1; calc <= 1; @(posedge clk);
      gravity_tick <= 0; btn_right <= 0; btn_rotate <= 0; calc <= 0; move <= 1; @(posedge clk); 
		move <= 0; @(posedge clk);

      // incrementing the index
		// ram_addr_a change, and index_eq_3 high on 4th tick
      load_block <= 1; @(posedge clk); 
		load_block <= 0; @(posedge clk);
      incr_i <= 1; @(posedge clk);  
		incr_i <= 0; @(posedge clk);
      incr_i <= 1; @(posedge clk); 
		incr_i <= 0; @(posedge clk);
      incr_i <= 1; @(posedge clk); 
		incr_i <= 0; @(posedge clk);

      $stop;
    end
endmodule 