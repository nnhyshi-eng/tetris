/* This is our game control module. It pieces together clear_line, draw, game_control_controller, and game_control_datapath
for the DE1_SoC.
It takes in clk, reset, gravity_tick, the four button inputs, and a 3 bit ram_data_out_a input
It outputs an 8 bit address, 3 bit ram data in, write enable signal for the ram, show_game_over signal,
	current x and y coordinates, current shape and rotation, and score_tick */

module game_control (clk, reset, gravity_tick, btn_left, btn_right, btn_down, btn_rotate,
                     ram_data_out_a, ram_addr_a, ram_data_in, ram_we, show_game_over,
                     curr_x, curr_y, curr_shape, curr_rot, score_tick);
	input logic clk, reset;
	input logic gravity_tick;
	input logic btn_left, btn_right, btn_down, btn_rotate;
	input logic [2:0] ram_data_out_a;

	output logic [7:0] ram_addr_a;
	output logic [2:0] ram_data_in;
	output logic ram_we;
	output logic show_game_over;

	output logic signed [4:0] curr_x;
	output logic signed [5:0] curr_y;

	output logic [2:0] curr_shape;
	output logic [1:0] curr_rot;

	output logic score_tick;
	
	// logic used in game control
	logic spawn, calc, move, load_block, incr_i;
	logic start, down, index_eq_3, game_over_flag;
	logic start_col, col_done, hit;
	
	// logic used in game conrol and collision
	logic signed [4:0] test_x;
	logic signed [5:0] test_y;
	logic [1:0] test_rot;
	

	logic [7:0] dp_ram_addr; // game control address
	logic [7:0] col_ram_addr; // collison address
   logic [2:0] dp_ram_data; // game control data in

   logic is_clearing, clear_done; // logic that is used for clearing the display
   logic [7:0] clear_addr; // address for clearing
	logic clear_line_start, clear_line_done; // "status signals" for clearing the display


   logic ram_write; // game control write enable signal
   logic cl_ram_we; // clear line write enable
   logic [7:0] cl_addr; // clear line address
   logic [2:0] cl_data_in; // clear line data_in


	always_ff @(posedge clk) begin
		if (reset) clear_addr <= 8'd0; // reset for clear address should set the address of ram back to 0
      else if (is_clearing) clear_addr <= clear_addr + 1'b1; // if its clearing currently then increasing the address by one
      else clear_addr <= 8'd0; // if its not set it back to 0
   end
   assign clear_done = (clear_addr == 8'd199); // clear done should be done when its reaches last address of ram

   assign ram_we = is_clearing | ram_write | cl_ram_we; // write enable should be on when its clearing, writing in new block or changing values of addresses

   always_comb begin
		if (is_clearing) ram_addr_a = clear_addr; // is its clearing set the address to every single address
		else if (clear_line_start) ram_addr_a = cl_addr; // if its clearing a line set the address to the address given from clear linemodule
		else if (ram_write) ram_addr_a = dp_ram_addr; // if ram write is true then the address should be the game controller output address
		else ram_addr_a = col_ram_addr; // if its neither then set the address to collision module to read from ram
   end

   always_comb begin
		if (is_clearing) ram_data_in = 3'd7; // If clearing, we should be drawing black with 3'd7
		else if (clear_line_start) ram_data_in = cl_data_in; // if we are clearing the line set inputs to the shape/color of thing outputted from clear line
		else ram_data_in = dp_ram_data; // else just take the game control data in 
   end

  // Instantiates game_control_controller, game_control_datapath, collision, and clear_line

	game_control_controller gcc (.*);

	game_control_datapath dcp (.clk(clk), .reset(reset),
		.start(start), .down(down), .index_eq_3(index_eq_3),
		.spawn(spawn), .calc(calc), .move(move), .load_block(load_block), .incr_i(incr_i),
		.gravity_tick(gravity_tick), .btn_left(btn_left), .btn_right(btn_right),
		.btn_down(btn_down), .btn_rotate(btn_rotate),
		.curr_x(curr_x), .test_x(test_x), .test_y(test_y),
		.curr_y(curr_y), .curr_shape(curr_shape), .curr_rot(curr_rot), .test_rot(test_rot),
		.ram_addr_a(dp_ram_addr), .ram_data_in(dp_ram_data), .game_over_flag(game_over_flag));

	collision c (.clk(clk),	.reset(reset),.done(col_done),.hit(hit),.test_x(test_x),.test_y(test_y),.shape(curr_shape),.data_out(ram_data_out_a),
	             .rotation(test_rot),.addr(col_ram_addr),.start_check(start_col));

	clear_line cl (.clk(clk),.reset(reset),.start(clear_line_start),.done(clear_line_done),.ram_we(cl_ram_we),
		                .addr(cl_addr),.data_out(ram_data_out_a),.data_in(cl_data_in), .score_tick(score_tick));


endmodule