onerror {resume}
quietly WaveActivateNextPane {} 0
add wave -noupdate /game_control_datapath_tb/clk
add wave -noupdate /game_control_datapath_tb/reset
add wave -noupdate /game_control_datapath_tb/spawn
add wave -noupdate /game_control_datapath_tb/calc
add wave -noupdate /game_control_datapath_tb/move
add wave -noupdate /game_control_datapath_tb/load_block
add wave -noupdate /game_control_datapath_tb/incr_i
add wave -noupdate /game_control_datapath_tb/gravity_tick
add wave -noupdate /game_control_datapath_tb/btn_left
add wave -noupdate /game_control_datapath_tb/btn_right
add wave -noupdate /game_control_datapath_tb/btn_down
add wave -noupdate /game_control_datapath_tb/btn_up
add wave -noupdate /game_control_datapath_tb/btn_rotate
add wave -noupdate /game_control_datapath_tb/start
add wave -noupdate /game_control_datapath_tb/down
add wave -noupdate /game_control_datapath_tb/index_eq_3
add wave -noupdate /game_control_datapath_tb/game_over_flag
add wave -noupdate -radix decimal /game_control_datapath_tb/curr_x
add wave -noupdate -radix decimal /game_control_datapath_tb/test_x
add wave -noupdate -radix decimal /game_control_datapath_tb/curr_y
add wave -noupdate -radix decimal /game_control_datapath_tb/test_y
add wave -noupdate /game_control_datapath_tb/curr_shape
add wave -noupdate -radix unsigned /game_control_datapath_tb/curr_rot
add wave -noupdate -radix unsigned /game_control_datapath_tb/test_rot
add wave -noupdate /game_control_datapath_tb/ram_addr_a
add wave -noupdate /game_control_datapath_tb/ram_data_in
TreeUpdate [SetDefaultTree]
WaveRestoreCursors {{Cursor 1} {108 ps} 0}
quietly wave cursor active 1
configure wave -namecolwidth 150
configure wave -valuecolwidth 100
configure wave -justifyvalue left
configure wave -signalnamewidth 1
configure wave -snapdistance 10
configure wave -datasetprefix 0
configure wave -rowmargin 4
configure wave -childrowmargin 2
configure wave -gridoffset 50
configure wave -gridperiod 100
configure wave -griddelta 2
configure wave -timeline 0
configure wave -timelineunits ps
update
WaveRestoreZoom {0 ps} {641 ps}
