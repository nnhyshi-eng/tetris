/*
top level module of tetris game
has ouputs into vga driver, hex display and inputs from the on board keys
*/
module DE1_SoC (HEX0, HEX1, HEX2, HEX3, HEX4, HEX5, KEY, LEDR, SW,
                     CLOCK_50, VGA_R, VGA_G, VGA_B, VGA_BLANK_N, VGA_CLK, VGA_HS, VGA_SYNC_N, VGA_VS);

	 output logic [6:0] HEX0, HEX1, HEX2, HEX3, HEX4, HEX5;
    output logic [9:0] LEDR;
    input  logic [3:0] KEY;
    input  logic [9:0] SW;

    input  CLOCK_50;
    output [7:0] VGA_R;
    output [7:0] VGA_G;
    output [7:0] VGA_B;
    output VGA_BLANK_N;
    output VGA_CLK;
    output VGA_HS;
    output VGA_SYNC_N;
    output VGA_VS;
	 
	 // initalize logic that will be transfered over to the vga driver inputs
    logic [9:0] x;
    logic [8:0] y;
    logic [7:0] r, g, b;
	 // create reset logic 
    logic reset;
    // button logic
	 // both input button logic and after meta stability and pulse buttton signals
    logic raw_left, raw_right, raw_rotate, raw_down;
    logic btn_left, btn_right, btn_rotate, btn_down;
	 
	 // reset is switch 9
    assign reset = SW[9]; 
	 
	 // key 3 is left
	 // key 2 is right
	 // key 1 is rotate
	 // key 0 is down
    assign raw_left = ~KEY[3]; 
    assign raw_right = ~KEY[2]; 
    assign raw_rotate = ~KEY[1]; 
    assign raw_down = ~KEY[0];
	 
	 // call meta stability on all the keys thare are used
	 meta_stability ml (.d(raw_left),.clk(CLOCK_50),.q(meta_stable_left));
	 meta_stability mr (.d(raw_right),.clk(CLOCK_50),.q(meta_stable_right));
	 meta_stability mrot (.d(raw_rotate),.clk(CLOCK_50),.q(meta_stable_rotation));
	 meta_stability md (.d(raw_down),.clk(CLOCK_50),.q(meta_stable_down));
	 
	 // call pulse module on all meta stabilized keys
    pulse left_edge (.clk(CLOCK_50),.button_in(meta_stable_left),.pulse_out(btn_left));
    pulse right_edge (.clk(CLOCK_50), .button_in(meta_stable_right),.pulse_out(btn_right));
    pulse rot_edge (.clk(CLOCK_50), .button_in(meta_stable_rotation),.pulse_out(btn_rotate));
    pulse down_edge (.clk(CLOCK_50), .button_in(meta_stable_down),.pulse_out(btn_down));
	
	 // logic for the gravity counter 
	 // and one bit singal for the gravity tick to move the block down one
    logic [24:0] gravity_counter;
	 logic gravity_tick;
	 
    always_ff @(posedge CLOCK_50) begin
        if (reset) begin // when reset set the counter back to 0 an the tick back to 0
            gravity_counter <= 0;
            gravity_tick <= 0;
        end else if (gravity_counter == 25'd25000000) begin // if the counter reached .5 seconds then make the 
																				// gravity tick to go down true 2.5 mil is 0.5 sec
            gravity_counter <= 0;
            gravity_tick <= 1'b1;
        end else begin // if the counter didn't reach it yet then increase the counter by one
            gravity_counter <= gravity_counter + 1'b1;
            gravity_tick <= 1'b0;
        end
    end
	 
	 // initalize logic used in between modules
	 // ram_addr_a is used by the game control logic to read and wrtie
	 // ram_addr_b is used by the draw module just to read
	 // ram_data_in is for game module
	 // ram_data_out_a is for game module
	 // ram_data_out_b is for draw module
    logic [7:0] ram_addr_a, ram_addr_b;
    logic [2:0] ram_data_in, ram_data_out_b, ram_data_out_a;
    logic ram_we, show_game_over;
    logic score_tick; // score tick used by score counter and lie clear
	 
	 // make current x and y signed to aviod looping back for negative numbers
	 // current x and y position of the block
    logic signed [4:0] curr_x; 
    logic signed [5:0] curr_y; 
    // current shape, rotation of block
    logic [2:0] curr_shape;
    logic [1:0] curr_rot;
    logic [7:0] vga_color_8bit; // 8 bit color from draw module
	 
	 // call ram with data in for port b 0 since we don't use it along witht he write enable
    RAM200x3 ram (.address_a(ram_addr_a),.address_b(ram_addr_b),.clock(CLOCK_50),
                  .data_a(ram_data_in),.data_b(3'b000),.wren_a(ram_we),.wren_b(1'b0),.q_a(ram_data_out_a), .q_b(ram_data_out_b));
	 // call game control 
    game_control gc (.clk(CLOCK_50), .reset(reset), .gravity_tick(gravity_tick),.btn_left(btn_left), .btn_right(btn_right),
                     .btn_down(btn_down), .btn_rotate(btn_rotate),.ram_data_out_a(ram_data_out_a),.ram_addr_a(ram_addr_a), .ram_data_in(ram_data_in), .ram_we(ram_we),
                     .show_game_over(show_game_over),.curr_x(curr_x), .curr_y(curr_y),.curr_shape(curr_shape), .curr_rot(curr_rot), .score_tick(score_tick));
    // create logic for the score counter and hex
    logic [3:0] tens, ones;	    
	 logic show_win;
	 
	 // call score counter
	 score_counter sc(.clk(CLOCK_50), .reset(reset), .inc_score(score_tick), .tens(tens), .ones(ones), .win_flag(show_win));
    // call the seg 7 on hex 1 and hex 0
	 seg7 display_ones (.bcd(ones), .leds(HEX0));
    seg7 display_tens (.bcd(tens), .leds(HEX1));
	 
	 // call the draw module
    draw d (.vga_x(x), .vga_y({1'b0, y}),.video_on(VGA_BLANK_N),.curr_x(curr_x), .curr_y(curr_y),.curr_shape(curr_shape), .curr_rot(curr_rot),
        .ram_data_out(ram_data_out_b), .ram_addr(ram_addr_b),.vga_color(vga_color_8bit),.show_game_over(show_game_over),.show_win(show_win));
		  
	 // split up the 8 bit color logic into r g b for the vga driver
    always_comb begin
        r = {vga_color_8bit[7:5], 5'b00000};
        g = {vga_color_8bit[4:2], 5'b00000};
        b = {vga_color_8bit[1:0], 6'b000000};
    end 
	 
	 // call the vga driver with the inputs 
    video_driver #(.WIDTH(640), .HEIGHT(480))v1 (.CLOCK_50(CLOCK_50), .reset(1'b0), .x(x), .y(y), .r(r), .g(g), .b(b),.VGA_R(VGA_R), .VGA_G(VGA_G), .VGA_B(VGA_B), .VGA_BLANK_N(VGA_BLANK_N),
                                                 .VGA_CLK(VGA_CLK), .VGA_HS(VGA_HS), .VGA_SYNC_N(VGA_SYNC_N), .VGA_VS(VGA_VS));
	 // unsued hexs are off
    assign HEX2 = '1;
    assign HEX3 = '1;
    assign HEX4 = '1;
    assign HEX5 = '1;
    // all leds are off
    assign LEDR[7:0] = 4'b0;

endmodule 