onerror {resume}
quietly WaveActivateNextPane {} 0
add wave -noupdate /clear_line_controller_tb/clk
add wave -noupdate /clear_line_controller_tb/reset
add wave -noupdate /clear_line_controller_tb/start
add wave -noupdate /clear_line_controller_tb/empty
add wave -noupdate /clear_line_controller_tb/row_eq_0
add wave -noupdate /clear_line_controller_tb/col_eq_9
add wave -noupdate /clear_line_controller_tb/shift_row_eq_1
add wave -noupdate /clear_line_controller_tb/done
add wave -noupdate /clear_line_controller_tb/ram_we
add wave -noupdate /clear_line_controller_tb/incr_row
add wave -noupdate /clear_line_controller_tb/reset_col
add wave -noupdate /clear_line_controller_tb/incr_col
add wave -noupdate /clear_line_controller_tb/load_s
add wave -noupdate /clear_line_controller_tb/decr_shift
add wave -noupdate /clear_line_controller_tb/reset_row
add wave -noupdate /clear_line_controller_tb/score_tick
add wave -noupdate /clear_line_controller_tb/addr_sel
add wave -noupdate /clear_line_controller_tb/dut5/ps
add wave -noupdate /clear_line_controller_tb/dut5/ns
TreeUpdate [SetDefaultTree]
WaveRestoreCursors {{Cursor 1} {3122 ps} 0}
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
WaveRestoreZoom {0 ps} {7611 ps}
