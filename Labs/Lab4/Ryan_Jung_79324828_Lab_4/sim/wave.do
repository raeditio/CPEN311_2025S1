onerror {resume}
quietly WaveActivateNextPane {} 0
add wave -noupdate /tb_ksa_fsm/dut/CLOCK_50
add wave -noupdate /tb_ksa_fsm/dut/reset
add wave -noupdate /tb_ksa_fsm/dut/s_q
add wave -noupdate /tb_ksa_fsm/dut/e_q
add wave -noupdate /tb_ksa_fsm/dut/s_address
add wave -noupdate /tb_ksa_fsm/dut/e_address
add wave -noupdate /tb_ksa_fsm/dut/d_address
add wave -noupdate /tb_ksa_fsm/dut/s_data
add wave -noupdate /tb_ksa_fsm/dut/d_data
add wave -noupdate /tb_ksa_fsm/dut/secretkey
add wave -noupdate /tb_ksa_fsm/dut/s_wren
add wave -noupdate /tb_ksa_fsm/dut/d_wren
add wave -noupdate /tb_ksa_fsm/dut/led0
add wave -noupdate /tb_ksa_fsm/dut/led1
add wave -noupdate /tb_ksa_fsm/dut/i
add wave -noupdate /tb_ksa_fsm/dut/j
add wave -noupdate /tb_ksa_fsm/dut/element_i
add wave -noupdate /tb_ksa_fsm/dut/element_j
add wave -noupdate /tb_ksa_fsm/dut/address_f
add wave -noupdate /tb_ksa_fsm/dut/f
add wave -noupdate /tb_ksa_fsm/dut/element_e
add wave -noupdate /tb_ksa_fsm/dut/data_check
add wave -noupdate /tb_ksa_fsm/dut/k
add wave -noupdate /tb_ksa_fsm/dut/key_element
add wave -noupdate /tb_ksa_fsm/dut/key
add wave -noupdate /tb_ksa_fsm/dut/state
TreeUpdate [SetDefaultTree]
WaveRestoreCursors {{Cursor 1} {6813475 ps} 0}
quietly wave cursor active 1
configure wave -namecolwidth 253
configure wave -valuecolwidth 207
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
WaveRestoreZoom {6813153 ps} {6814060 ps}
