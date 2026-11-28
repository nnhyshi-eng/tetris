# Create work library
vlib work

# Compile Verilog
#     All Verilog files that are part of this design should have
#     their own "vlog" line below.
vlog "./altera_up_avalon_video_vga_timing.v"
vlog "./CLOCK25_PLL/CLOCK25_PLL_0002.v"
vlog "./CLOCK25_PLL.v"
vlog "./video_driver.sv"
vlog "./DE1_SoC.sv"
vlog "./collision_control.sv"
vlog "./collision_datapath.sv"
vlog "./shape_lookup.sv"
vlog "./game_control_controller.sv"
vlog "./game_control_datapath.sv"
vlog "./RAM200x3.v"
vlog "./lfsr.sv"
vlog "./lfsr_tb.sv"
vlog "./draw.sv"
vlog "./score_counter.sv"
vlog "./seg7.sv"
vlog "./collision.sv"
vlog "./game_control.sv"
vlog "./pulse.sv"
vlog "./clear_line_controller.sv"
vlog "./clear_line_datapath.sv"
vlog "./clear_line.sv"
vlog "./meta_stability.sv"
vlog "./score_counter_tb.sv"
vlog "./game_control_controller_tb.sv"
vlog "./game_control_datapath_tb.sv"
vlog "./draw_tb.sv"
vlog "./collision_datapath_tb.sv"
vlog "./clear_line_datapath_tb.sv"
vlog "./clear_line_controller_tb.sv"
vlog "./collision_control_tb.sv"

# Call vsim to invoke simulator
#     Make sure the last item on the line is the name of the
#     testbench module you want to execute.
vsim -voptargs="+acc" -t 1ps -lib work game_control_controller_tb -Lf altera_lnsim_ver

# Source the wave do file
#     This should be the file that sets up the signal window for
#     the module you are testing.
do game_control_controller_wave.do

# Set the window types
view wave
view structure
view signals

# Run the simulation
run -all

# End
