/* This is testbench for our score counter module. We increase the score ten times and show the score and digits that are displayed
onto the hex display, then we increase it twice more to show that the HEX display does not change since our max score is 10. */
module score_counter_tb();
    logic clk, reset;
    logic inc_score;
    logic [3:0] tens, ones;
    logic win_flag;

    score_counter dut (.*);

    initial begin
        clk <= 0;
        forever #10 clk <= ~clk;
    end

    initial begin
    // Reset and initialize inc_score to be zero
		reset <= 1; inc_score <= 0; repeat(2)@(posedge clk);
      reset <= 0; $display("[%0t] reset released, score is: %0d%0d", $time, tens, ones); @(posedge clk);
      for (int i = 1; i <= 12; i++) begin // increment it twelve times to show that HEX display no longer increments after 10
			inc_score <= 1; @(posedge clk);
         inc_score <= 0; @(posedge clk);
         $display("[%0t] user cleared a line #%0d score is: %0d%0d", $time, i, tens, ones);
         if (win_flag) begin
				$display("player won win flag is true");
         end
         repeat(3) @(posedge clk);
      end
		// reset to make sure that coutner goes back to 0 
      reset <= 1; @(posedge clk);
		reset <= 0; @(posedge clk);
      $display("[%0t] reset was pressed score is: %0d%0d | win_flag: %b", $time, tens, ones, win_flag); @(posedge clk);
      reset <= 0; repeat(3) @(posedge clk);

		$stop;
	end
endmodule