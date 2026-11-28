onerror {resume}
quietly WaveActivateNextPane {} 0
add wave -noupdate /collision_control_tb/clk
add wave -noupdate /collision_control_tb/reset
add wave -noupdate /collision_control_tb/start_check
add wave -noupdate /collision_control_tb/hit_bound
add wave -noupdate /collision_control_tb/is_empty
add wave -noupdate /collision_control_tb/index_eq_3
add wave -noupdate /collision_control_tb/load
add wave -noupdate /collision_control_tb/calc
add wave -noupdate /collision_control_tb/incr_index
add wave -noupdate /collision_control_tb/done
add wave -noupdate /collision_control_tb/hit
add wave -noupdate /collision_control_tb/dut6/ps
add wave -noupdate /collision_control_tb/dut6/ns
TreeUpdate [SetDefaultTree]
WaveRestoreCursors {{Cursor 1} {3818 ps} 0}
quietly wave cursor active 1
configure wave -namecolwidth 150
configure wave -valuecolwidth 91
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
WaveRestoreZoom {0 ps} {22864 ps}
