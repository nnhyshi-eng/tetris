onerror {resume}
quietly WaveActivateNextPane {} 0
add wave -noupdate /game_control_controller_tb/reset
add wave -noupdate /game_control_controller_tb/clk
add wave -noupdate /game_control_controller_tb/start
add wave -noupdate /game_control_controller_tb/col_done
add wave -noupdate /game_control_controller_tb/hit
add wave -noupdate /game_control_controller_tb/down
add wave -noupdate /game_control_controller_tb/index_eq_3
add wave -noupdate /game_control_controller_tb/btn_start
add wave -noupdate /game_control_controller_tb/game_over_flag
add wave -noupdate /game_control_controller_tb/clear_done
add wave -noupdate /game_control_controller_tb/clear_line_done
add wave -noupdate /game_control_controller_tb/spawn
add wave -noupdate /game_control_controller_tb/calc
add wave -noupdate /game_control_controller_tb/start_col
add wave -noupdate /game_control_controller_tb/off_col
add wave -noupdate /game_control_controller_tb/move
add wave -noupdate /game_control_controller_tb/load_block
add wave -noupdate /game_control_controller_tb/ram_write
add wave -noupdate /game_control_controller_tb/incr_i
add wave -noupdate /game_control_controller_tb/show_game_over
add wave -noupdate /game_control_controller_tb/is_clearing
add wave -noupdate /game_control_controller_tb/clear_line_start
add wave -noupdate /game_control_controller_tb/dut3/ps
add wave -noupdate /game_control_controller_tb/dut3/ns
TreeUpdate [SetDefaultTree]
WaveRestoreCursors {{Cursor 1} {5221 ps} 0}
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
WaveRestoreZoom {0 ps} {7618 ps}
