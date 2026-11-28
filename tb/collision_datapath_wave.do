onerror {resume}
quietly WaveActivateNextPane {} 0
add wave -noupdate /collision_datapath_tb/clk
add wave -noupdate /collision_datapath_tb/test_x
add wave -noupdate /collision_datapath_tb/test_y
add wave -noupdate /collision_datapath_tb/shape
add wave -noupdate /collision_datapath_tb/data_out
add wave -noupdate /collision_datapath_tb/rotation
add wave -noupdate /collision_datapath_tb/load
add wave -noupdate /collision_datapath_tb/calc
add wave -noupdate /collision_datapath_tb/incr_index
add wave -noupdate /collision_datapath_tb/hit_bound
add wave -noupdate /collision_datapath_tb/is_empty
add wave -noupdate /collision_datapath_tb/index_eq_3
add wave -noupdate /collision_datapath_tb/addr
TreeUpdate [SetDefaultTree]
WaveRestoreCursors {{Cursor 1} {283 ps} 0}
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
