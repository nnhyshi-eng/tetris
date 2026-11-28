/*
control portion of collision control
inputs are one bit clk, reset, start_check from the game control,
status singals are one bit hit_bound to singal whether a block hit a boundary of the game,
one bit is_empty to singal that the current coordinate is empty,
one bit index_eq_3 to signal iif the fsm finished looping through all 4 blocks of the tetris piece

outputs are one bit done to signal the end of the system, one bit hit to singal
that the block hit something wether that be a bound, block, or the floor

control signals are one bit load to block index to equal 0
one bit calc to singal the calculation of the potential coordinates inside the block grid
one bit incr_index to singal incrementing the block index
*/
module collision_control (clk, reset, start_check, is_empty, index_eq_3, load, calc, incr_index, done, hit, hit_bound);

	input logic clk, reset;
	input logic start_check;
   input logic hit_bound, is_empty, index_eq_3;
    
   output logic load, calc, incr_index;
   output logic done, hit;
	 
	// the states used are s_idle where it waits for the start signal from the game controller that transitions to s_calc
	// s_calc state to calcultae the potential coordiantes then transitions to s_bound
	// s_bound to check if the potential coordinates hit a bound then transitions to s_wait
	// s_wait to wait for the output from the RAM transitions to s_check_RAM
	// s_check_RAM to check the output from the RAM if its not empty it goes to s_collide and if we've checked al the blocks
	// in the piece and its empty on the last block it transitions to s_safe if not then transitions to s_calc
	// s_collide is to output a hit and done signal for the game control module this transitions back to s-Idle this holds any kind
	// of collision wall, block, etc
	// s_safe is to output a done singal for game control module thsi transitions back to s_idle
	enum logic [2:0] {s_idle, s_calc, s_bound, s_wait, s_check_ram, s_collide, s_safe} ps, ns;
	
	// colmbinational logic from ASMD chart explained above
	always_comb begin
        ns = ps;
		case(ps)
			s_idle: ns = start_check ? s_calc : s_idle;
			s_calc: ns = s_bound;
			s_bound: ns = hit_bound ? s_collide : s_wait;
			s_wait: ns = s_check_ram;
			s_check_ram: begin
				if(is_empty & index_eq_3) ns = s_safe;
				else if(~is_empty) ns = s_collide;
				else ns = s_calc;
			end
			s_collide: ns = s_idle;
			s_safe: ns = s_idle;
         default: ns = ps;
		endcase
	end
	
	// synchrnous reset 
	always_ff @(posedge clk) begin 
		if(reset) ps <= s_idle;
		else ps <= ns;
	end
	
	// assign the control signals based on the asmd chart on lab report 
	assign load = (ps == s_idle) & start_check;
	assign calc = (ps == s_calc);
	assign incr_index = (ps == s_check_ram) & is_empty & ~index_eq_3;
	assign done = (ps == s_safe || ps == s_collide);
	assign hit = (ps == s_collide);
endmodule