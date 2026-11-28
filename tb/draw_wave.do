onerror {resume}
quietly WaveActivateNextPane {} 0
add wave -noupdate /draw_tb/vga_x
add wave -noupdate /draw_tb/vga_y
add wave -noupdate /draw_tb/video_on
add wave -noupdate /draw_tb/curr_x
add wave -noupdate /draw_tb/curr_y
add wave -noupdate /draw_tb/curr_shape
add wave -noupdate /draw_tb/curr_rot
add wave -noupdate /draw_tb/ram_data_out
add wave -noupdate /draw_tb/show_game_over
add wave -noupdate /draw_tb/show_win
add wave -noupdate /draw_tb/ram_addr
add wave -noupdate /draw_tb/vga_color
add wave -noupdate /draw_tb/clk
TreeUpdate [SetDefaultTree]
WaveRestoreCursors {{Cursor 1} {11727 ps} 0}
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
WaveRestoreZoom {0 ps} {22886 ps}
