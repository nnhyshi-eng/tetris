onerror {resume}
quietly WaveActivateNextPane {} 0
add wave -noupdate /score_counter_tb/clk
add wave -noupdate /score_counter_tb/reset
add wave -noupdate /score_counter_tb/inc_score
add wave -noupdate -radix unsigned /score_counter_tb/tens
add wave -noupdate -radix unsigned /score_counter_tb/ones
add wave -noupdate /score_counter_tb/win_flag
TreeUpdate [SetDefaultTree]
WaveRestoreCursors {{Cursor 1} {519 ps} 0}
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
WaveRestoreZoom {0 ps} {2795 ps}
