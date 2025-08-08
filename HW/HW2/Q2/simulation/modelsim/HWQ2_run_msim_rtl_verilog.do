transcript on
if {[file exists rtl_work]} {
	vdel -lib rtl_work -all
}
vlib rtl_work
vmap work rtl_work

vlog -sv -work work +incdir+C:/Users/Ryan/OneDrive\ -\ UBC/Documents/CPEN\ 311/Homeworks/HW2/Q2 {C:/Users/Ryan/OneDrive - UBC/Documents/CPEN 311/Homeworks/HW2/Q2/fsm_q2.sv}

