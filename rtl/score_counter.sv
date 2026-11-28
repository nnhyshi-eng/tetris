/* 
score_counter module is used to keep track of score to display on hex display
inputs are one bit clk, one bit reset, one bit inc_score that comes from the clear_line module
outputs are 4 bit tens and ones that are going to be used in seg 7 module
one bit win_flag to signal that we reached the max number of points
*/
module score_counter (clk, reset, inc_score, tens, ones, win_flag);
	input logic clk, reset;
	input logic inc_score;
	output logic [3:0] tens, ones;
	// internal logic to keep track of total score accumulated
   logic [3:0] total_score;
	output win_flag;
	
   always_ff @(posedge clk) begin
		if (reset) begin
			total_score <= 4'd0; // if reset set score to 0
      end 
      else if (inc_score && (total_score < 4'd10)) begin // increase the score until 10
			total_score <= total_score + 1'b1;
      end
   end

   always_comb begin
		if (total_score == 4'd10) begin // this is ued to create the ones and tens for the hex display
			tens = 4'd1; // if score is ten the tens place should be 1
         ones = 4'd0;
      end 
      else begin
			tens = 4'd0;
         ones = total_score; // if not then ones score should be the total score since max is 10
      end
	end
	
	assign win_flag = (tens >= 4'd1); // win when score is 10

endmodule 