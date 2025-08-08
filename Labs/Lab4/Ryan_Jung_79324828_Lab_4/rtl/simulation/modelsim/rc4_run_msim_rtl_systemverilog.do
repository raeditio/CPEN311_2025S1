transcript on
if {[file exists rtl_work]} {
	vdel -lib rtl_work -all
}
vlib rtl_work
vmap work rtl_work

vlog -sv -work work +incdir+C:/Quartus\ Projects/Labs/Lab4/Ryan_Jung_79324828_Lab_4/rtl {C:/Quartus Projects/Labs/Lab4/Ryan_Jung_79324828_Lab_4/rtl/sevensegmentdisplaydecoder.v}
vlog -sv -work work +incdir+C:/Quartus\ Projects/Labs/Lab4/Ryan_Jung_79324828_Lab_4/rtl {C:/Quartus Projects/Labs/Lab4/Ryan_Jung_79324828_Lab_4/rtl/ksa.sv}
vlog -sv -work work +incdir+C:/Quartus\ Projects/Labs/Lab4/Ryan_Jung_79324828_Lab_4/rtl {C:/Quartus Projects/Labs/Lab4/Ryan_Jung_79324828_Lab_4/rtl/ksa_fsm.sv}
vcom -93 -work work {C:/Quartus Projects/Labs/Lab4/Ryan_Jung_79324828_Lab_4/rtl/s_memory.vhd}
vcom -93 -work work {C:/Quartus Projects/Labs/Lab4/Ryan_Jung_79324828_Lab_4/rtl/d_memory.vhd}
vcom -93 -work work {C:/Quartus Projects/Labs/Lab4/Ryan_Jung_79324828_Lab_4/rtl/e_memory_task3_8.vhd}

