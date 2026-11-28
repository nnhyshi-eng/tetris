/*
control singal are 
one bit spawn to sngal spawning of new block at the top cetner
one bit calc to calculate the potential coordinates of anchjor block based on user input of gravity
one bit load_block to load the block_index to 0
one bit incr_i to increment the block index
one bit move to singal locking in the new move in place

status signals are start to signal when the user presses a button or when the gravity tick happens
one bit down to signal when the movement of the block is going down
one bit index_eq_3 to singal when its done checking all 4 blocks in a piece
one bit game_over_flag to signal when the game should be fished

inputs are one bit reset, one bit clock
one bit col_done to signal finishing with the collision module
one bit hit to signal that the block hit something
one bit clear_done tos signal the end of clearing the module 
pone bit clear_line_done to signal end of clear_line module
outputs are 
one bit show_game_over to signal draw mdodule to show red screen
one bit is_clearing to singal clearing the of the display
one bit clear_line_start to signal the start of the clear_line module
one bit start_col to singal the start of collision module
one bit ram_write to turnon the write enable signal
*/
module game_control_controller(reset, clk, start, col_done, clear_line_done, clear_line_start, hit, down, index_eq_3, spawn, calc, start_col, move, load_block, ram_write, incr_i, game_over_flag, show_game_over, is_clearing, clear_done);
	input logic reset, clk;
	input logic start, col_done, hit, down, index_eq_3;
	input logic game_over_flag, clear_done, clear_line_done;
	output logic spawn, calc, start_col, move, load_block, ram_write, incr_i;
	output logic show_game_over, is_clearing, clear_line_start;
	
	// s_clear is where we clear the monitor it transitions into s_init
	// s_init is where we initalize the block coordinates for anchor block this transitions to s_dile
	// s_idle is where we wait for the start signal of the overall game this transitions to s_calc is start is true
	// s_calc is where we calculate the potential coordinates of the anchor block from user inuput or gravity tick it transitions to s_collision
	// s_collison is where th estart our collision module this transitions to s_wait 
	// s_wait is where we wait for the end of the collision module it transitions to either s_place if there is a valid place to place to block locked block
	// or s_move where we save the new coordiantes of that block in the tetris piece since it wasn't hit
	// or s_idle since the block that it was checking hit another block or wall
	// s_move is where to save the safe block indexes this transitions to s_idle to continue moving block
	// s_place is where to set the block index to 0 this transitions to s_write 
	// s_write is where to set the write enable signal to true and write into RAMthis transitions to either s_incr if not
	// all the blocks are written in or s_clear_line if al the blcoks are written
	// s_incr is where it increments the block index it transitionst o s_write
	// s_clear_line is when the clear_linemodules starts this trnsitions to s_clear_line_wait
	// s_clear_line_wait is where we wait for the done signal out of the clear line if there isn't any it loops back
	// if it is done it checks the game over flag is game over it goes to s_game_over
	// if it isn't it goes back to0 s_init
	// s_game_over is where the fsm tell the draw module to set the display to red
	// you can only get out of this state when you reset system
	enum logic [3:0] {s_clear, s_init, s_idle, s_calc, s_collision, s_wait, s_move, s_place, s_write, s_clear_line, s_clear_line_wait, s_incr, s_game_over} ps, ns;
	
	// combination logic of the transition between states
	// covered above also in ASMD chart
	always_comb begin
        ns = ps; 
		case(ps)
         s_clear: ns = clear_done ? s_init : s_clear;
			s_init: ns = s_idle;
			s_idle: ns = start ? s_calc : s_idle;
			s_calc: ns = s_collision;
			s_collision: ns = s_wait;
			s_wait: begin
                if (col_done) begin
                    if (~hit) ns = s_move;
				    else if (hit & ~down) ns = s_idle;
				    else ns = s_place;
                end else begin
                    ns = s_wait;
                end
            end
			s_move: ns = s_idle;
			s_place: ns = s_write; 
			s_write: ns = index_eq_3 ? s_clear_line : s_incr;
			s_clear_line: ns = s_clear_line_wait;
			s_clear_line_wait: ns = clear_line_done ? (game_over_flag ? s_game_over : s_init) : s_clear_line_wait;
         s_incr: ns = s_write; 
			s_game_over: ns = s_game_over; 
         default: ns = ps;
		endcase
	end
	
	// synchronus reset
	// goes back to s_clear when rested
	always_ff @(posedge clk) begin
		if(reset) ps <= s_clear; 
		else ps <= ns;
	end
	
	// assignments of control signals 
	// from asmd chart in lab report
   assign is_clearing = (ps == s_clear);
	assign spawn = (ps == s_init);
	assign calc = (ps == s_idle) & start; 
	assign start_col = (ps == s_collision);
	assign off_col = (ps == s_wait);
	assign move = (ps == s_move);
	assign load_block = (ps == s_place);
	assign ram_write = (ps == s_write) || (ps == s_clear); 
	assign incr_i = (ps == s_incr);
	assign show_game_over = (ps == s_game_over);
	assign clear_line_start = (ps == s_clear_line) || ps == (s_clear_line_wait);
	
endmodule 