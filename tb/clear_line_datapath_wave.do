onerror {resume}
quietly WaveActivateNextPane {} 0
add wave -noupdate /clear_line_datapath_tb/clk
add wave -noupdate /clear_line_datapath_tb/incr_row
add wave -noupdate /clear_line_datapath_tb/reset_col
add wave -noupdate /clear_line_datapath_tb/incr_col
add wave -noupdate /clear_line_datapath_tb/load_s
add wave -noupdate /clear_line_datapath_tb/decr_shift
add wave -noupdate /clear_line_datapath_tb/reset_row
add wave -noupdate /clear_line_datapath_tb/addr_sel
add wave -noupdate /clear_line_datapath_tb/data_out
add wave -noupdate /clear_line_datapath_tb/empty
add wave -noupdate /clear_line_datapath_tb/row_eq_0
add wave -noupdate /clear_line_datapath_tb/col_eq_9
add wave -noupdate /clear_line_datapath_tb/shift_row_eq_1
add wave -noupdate -radix unsigned /clear_line_datapath_tb/addr
add wave -noupdate -radix unsigned /clear_line_datapath_tb/data_in
add wave -noupdate -radix unsigned /clear_line_datapath_tb/dut4/curr_row
add wave -noupdate -radix unsigned /clear_line_datapath_tb/dut4/shift_row
add wave -noupdate -radix unsigned /clear_line_datapath_tb/dut4/curr_col
TreeUpdate [SetDefaultTree]
WaveRestoreCursors {{Cursor 1} {96 ps} 0}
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
WaveRestoreZoom {0 ps} {1 ns}
