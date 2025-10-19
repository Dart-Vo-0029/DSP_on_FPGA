transcript on
if {[file exists rtl_work]} {
	vdel -lib rtl_work -all
}
vlib rtl_work
vmap work rtl_work

vlog -vlog01compat -work work +incdir+E:/Hais_files/hk_251/DSP_FPGA/Lab_content/DE10_LAB_1 {E:/Hais_files/hk_251/DSP_FPGA/Lab_content/DE10_LAB_1/triangle_wave.v}
vlog -vlog01compat -work work +incdir+E:/Hais_files/hk_251/DSP_FPGA/Lab_content/DE10_LAB_1 {E:/Hais_files/hk_251/DSP_FPGA/Lab_content/DE10_LAB_1/top_wave.v}
vlog -vlog01compat -work work +incdir+E:/Hais_files/hk_251/DSP_FPGA/Lab_content/DE10_LAB_1 {E:/Hais_files/hk_251/DSP_FPGA/Lab_content/DE10_LAB_1/square_wave.v}
vlog -vlog01compat -work work +incdir+E:/Hais_files/hk_251/DSP_FPGA/Lab_content/DE10_LAB_1 {E:/Hais_files/hk_251/DSP_FPGA/Lab_content/DE10_LAB_1/sine_wave.v}
vlog -vlog01compat -work work +incdir+E:/Hais_files/hk_251/DSP_FPGA/Lab_content/DE10_LAB_1 {E:/Hais_files/hk_251/DSP_FPGA/Lab_content/DE10_LAB_1/sawtooth_wave.v}
vlog -vlog01compat -work work +incdir+E:/Hais_files/hk_251/DSP_FPGA/Lab_content/DE10_LAB_1 {E:/Hais_files/hk_251/DSP_FPGA/Lab_content/DE10_LAB_1/piso_converter.v}
vlog -vlog01compat -work work +incdir+E:/Hais_files/hk_251/DSP_FPGA/Lab_content/DE10_LAB_1 {E:/Hais_files/hk_251/DSP_FPGA/Lab_content/DE10_LAB_1/noise_wave.v}
vlog -vlog01compat -work work +incdir+E:/Hais_files/hk_251/DSP_FPGA/Lab_content/DE10_LAB_1 {E:/Hais_files/hk_251/DSP_FPGA/Lab_content/DE10_LAB_1/mulin_oneout.v}
vlog -vlog01compat -work work +incdir+E:/Hais_files/hk_251/DSP_FPGA/Lab_content/DE10_LAB_1 {E:/Hais_files/hk_251/DSP_FPGA/Lab_content/DE10_LAB_1/i2c_master.v}
vlog -vlog01compat -work work +incdir+E:/Hais_files/hk_251/DSP_FPGA/Lab_content/DE10_LAB_1 {E:/Hais_files/hk_251/DSP_FPGA/Lab_content/DE10_LAB_1/i2c_config.v}
vlog -vlog01compat -work work +incdir+E:/Hais_files/hk_251/DSP_FPGA/Lab_content/DE10_LAB_1 {E:/Hais_files/hk_251/DSP_FPGA/Lab_content/DE10_LAB_1/Hex_display.v}
vlog -vlog01compat -work work +incdir+E:/Hais_files/hk_251/DSP_FPGA/Lab_content/DE10_LAB_1 {E:/Hais_files/hk_251/DSP_FPGA/Lab_content/DE10_LAB_1/ecg_wave.v}
vlog -vlog01compat -work work +incdir+E:/Hais_files/hk_251/DSP_FPGA/Lab_content/DE10_LAB_1 {E:/Hais_files/hk_251/DSP_FPGA/Lab_content/DE10_LAB_1/clk_div.v}
vlog -vlog01compat -work work +incdir+E:/Hais_files/hk_251/DSP_FPGA/Lab_content/DE10_LAB_1 {E:/Hais_files/hk_251/DSP_FPGA/Lab_content/DE10_LAB_1/amp_mode.v}
vlog -vlog01compat -work work +incdir+E:/Hais_files/hk_251/DSP_FPGA/Lab_content/DE10_LAB_1 {E:/Hais_files/hk_251/DSP_FPGA/Lab_content/DE10_LAB_1/add_signal.v}

