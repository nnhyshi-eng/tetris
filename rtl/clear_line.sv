/* 
connects clear line datapath and controller together
inputs are one bit clk, reset, start and 3 bit data_out to store the output (color of block) from the RAM
outputs are one bit done, write enable for the ram (ram_we), one bit score_tick to singal increase in score
8 bit address for the ram, 3 bit data_in (color of the block) to store in RAM
*/
module clear_line(clk, reset, start, done, ram_we, addr, data_out, data_in, score_tick);
	input logic clk, reset, start;
	output logic done, ram_we, score_tick;
	output logic [7:0] addr;
	output logic [2:0] data_in;
	input logic [2:0] data_out;
	logic empty, row_eq_0, col_eq_9, shift_row_eq_1, incr_row, reset_col, incr_col, 
			load_s, decr_shift, reset_row; // control and status signals
	logic [1:0] addr_sel; // used to select which address to out put to the overall clear_line module
	
	// calls clear line controller and datapath
	clear_line_controller ccl(.*);
	clear_line_datapath ccd (.*);
	
endmodule 