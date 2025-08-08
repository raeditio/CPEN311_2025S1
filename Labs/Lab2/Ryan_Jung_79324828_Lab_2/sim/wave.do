onerror {resume}
quietly WaveActivateNextPane {} 0
add wave -noupdate /tb_ReadFlash/uut/clk
add wave -noupdate /tb_ReadFlash/uut/TD_CLK27
add wave -noupdate /tb_ReadFlash/uut/flash_mem_waitrequest
add wave -noupdate /tb_ReadFlash/uut/flash_mem_readdata_valid
add wave -noupdate /tb_ReadFlash/uut/flash_mem_readdata
add wave -noupdate /tb_ReadFlash/uut/playing
add wave -noupdate /tb_ReadFlash/uut/direction
add wave -noupdate /tb_ReadFlash/uut/reset_addr
add wave -noupdate /tb_ReadFlash/uut/speed_up_event
add wave -noupdate /tb_ReadFlash/uut/speed_down_event
add wave -noupdate /tb_ReadFlash/uut/speed_reset_event
add wave -noupdate /tb_ReadFlash/uut/flash_mem_read
add wave -noupdate /tb_ReadFlash/uut/flash_mem_address
add wave -noupdate /tb_ReadFlash/uut/flash_data
add wave -noupdate /tb_ReadFlash/uut/new_sample
add wave -noupdate /tb_ReadFlash/uut/frequency_divider
add wave -noupdate /tb_ReadFlash/uut/sample_index
add wave -noupdate /tb_ReadFlash/uut/state
TreeUpdate [SetDefaultTree]
WaveRestoreCursors {{Cursor 1} {0 ps} 0}
quietly wave cursor active 0
configure wave -namecolwidth 150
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
WaveRestoreZoom {0 ps} {1 ns}
