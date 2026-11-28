// In this testbench, we test the behavior of collision control module. We test the behavior of colliding with the border,
// collision with an previously placed block, no collision case where the tetris block is in an empty space, collision case
// where the collision happens at the very last block we test. All of our tests makes sure that our module behaves correctly
// and a block will not be misplaced.
module collision_control_tb();

	logic clk, reset;
   logic start_check;
   logic hit_bound, is_empty, index_eq_3;

   logic load, calc, incr_index;
   logic done, hit;

   collision_control dut6 (.*);

   initial begin
		clk <= 0;
      forever #10 clk <= ~clk;
   end

	initial begin
		// reset and initilize everything to zero
      reset <= 1; start_check <= 0;
      hit_bound <= 0; is_empty <= 0; index_eq_3 <= 0;
      repeat(2) @(posedge clk);
      reset <= 0; @(posedge clk);

		// Test hiting a bound instantly
      start_check <= 1; @(posedge clk);
		start_check <= 0; @(posedge clk); // should move s_idle -> s_calc -> s_bound

		// move to s_collide
      hit_bound <= 1; @(posedge clk);

		// reset for next test
      hit_bound <= 0; @(posedge clk); // go back to s_idle

		// hit a already placed block "locked block"
      start_check <= 1; @(posedge clk);
		start_check <= 0; @(posedge clk); // s_idle -> s_calc -> s_bound
      @(posedge clk); // go to s_wait
      @(posedge clk); // go to s_check_ram
      is_empty <= 0;// ram had color so not an empty space
      @(posedge clk); // go to s_collide

      is_empty <= 1; @(posedge clk); // go back to s_idle

		// "safe move" all 4 blocks don't hit anythgng
      start_check <= 1; @(posedge clk);
		start_check <= 0; is_empty <= 1; hit_bound <= 0; index_eq_3 <= 0;

      // First block
      @(posedge clk); // s_bound
      @(posedge clk); // s_wait
      @(posedge clk); // s_check_ram
      @(posedge clk); // s_calc and incr_index is true

      // Second Block
      @(posedge clk); // s_bound
      @(posedge clk); // s_wait
      @(posedge clk); // s_check_ram
      @(posedge clk); // s_calc and incr_index is true

      // Third block
      @(posedge clk); // s_bound
      @(posedge clk); // s_wait
      @(posedge clk); // s_check_ram
      @(posedge clk); // s_calc and incr_index is true

      // last block check
      @(posedge clk); // s_bound
      @(posedge clk); // s_wait
      // index is equal to three meaning we've checked all four blocks
      index_eq_3 <= 1; @(posedge clk); // s_check_ram
      @(posedge clk); // go to s_safe
      index_eq_3 <= 0; @(posedge clk); // go back to s_idle

		// collide with a already placed block on the 4th block that we are checking
      start_check <= 1; @(posedge clk);
		start_check <= 0; is_empty <= 1; hit_bound <= 0; index_eq_3 <= 0;

      repeat(3) begin
			@(posedge clk); // s_bound
         @(posedge clk); // s_wait
         @(posedge clk); // s_check_ram
         @(posedge clk); // s_calc
		end
      // 4th block check
      @(posedge clk); // to s_bound
      @(posedge clk); // to s_wait
      index_eq_3 <= 1; is_empty <= 0; // already block there
      @(posedge clk); // to s_check_ram

      @(posedge clk); // goes to s_collide since its not emptyt
      @(posedge clk); // goes back to s_idle

      $stop;
    end
endmodule