onerror {resume}
quietly WaveActivateNextPane {} 0
add wave -noupdate /tb_ToneAndLED/clk
add wave -noupdate /tb_ToneAndLED/tone_sel
add wave -noupdate /tb_ToneAndLED/squarewave
add wave -noupdate /tb_ToneAndLED/LED
add wave -noupdate /tb_ToneAndLED/counter_1hz
add wave -noupdate /tb_ToneAndLED/clk_1hz
add wave -noupdate /tb_ToneAndLED/led_pos
add wave -noupdate /tb_ToneAndLED/direction
TreeUpdate [SetDefaultTree]
WaveRestoreCursors {{Cursor 1} {1299999143 ps} 0}
quietly wave cursor active 1
configure wave -namecolwidth 234
configure wave -valuecolwidth 100
configure wave -justifyvalue left
configure wave -signalnamewidth 0
configure wave -snapdistance 10
configure wave -datasetprefix 0
configure wave -rowmargin 4
configure wave -childrowmargin 2
configure wave -gridoffset 0
configure wave -gridperiod 1
configure wave -griddelta 40
configure wave -timeline 0
configure wave -timelineunits ps
update
WaveRestoreZoom {0 ps} {458 ps}
