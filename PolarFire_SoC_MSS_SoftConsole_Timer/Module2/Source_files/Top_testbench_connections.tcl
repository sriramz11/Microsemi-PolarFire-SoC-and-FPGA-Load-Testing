# Microsemi Tcl Script
# libero
# Date: Sat December 23, 2023
# Directory C:\PF_SoC_Discovery_kit_lab_2023.2\Source_files
# File C:\PF_SoC_Discovery_kit_lab_2023.2\Source_files\Top_testbench.tcl

sd_connect_pins -sd_name {Top_testbench} -pin_names {"CLK_GEN_C0_0:CLK" "Top_0:REFCLK"} 
sd_connect_pins -sd_name {Top_testbench} -pin_names {"CLK_GEN_C0_0:CLK" "Top_0:REFCLK_N"} 
sd_connect_pins -sd_name {Top_testbench} -pin_names {"RESET_GEN_C0_0:RESET" "Top_0:EXT_RST_N"} 
sd_invert_pins -sd_name {Top_testbench} -pin_names {"Top_0:REFCLK_N"} 
sd_connect_pins_to_constant -sd_name {Top_testbench} -pin_names {Top_0:MMUART_1_RXD} -value {GND} 
sd_connect_pins_to_constant -sd_name {Top_testbench} -pin_names {Top_0:MMUART_2_RXD_F2M} -value {GND} 
sd_connect_pins_to_constant -sd_name {Top_testbench} -pin_names {Top_0:MMUART_4_RXD} -value {GND}
sd_connect_pins_to_constant -sd_name {Top_testbench} -pin_names {Top_0:GPIO_2_F2M_30} -value {GND}  
sd_connect_pins_to_constant -sd_name {Top_testbench} -pin_names {Top_0:GPIO_2_F2M_31} -value {GND} 
sd_mark_pins_unused -sd_name {Top_testbench} -pin_names {Top_0:MMUART_1_TXD} 
sd_mark_pins_unused -sd_name {Top_testbench} -pin_names {Top_0:MMUART_2_TXD_M2F}
sd_mark_pins_unused -sd_name {Top_testbench} -pin_names {Top_0:MMUART_4_TXD} 
sd_mark_pins_unused -sd_name {Top_testbench} -pin_names {Top_0:GPIO_2_M2F_16} 
sd_mark_pins_unused -sd_name {Top_testbench} -pin_names {Top_0:GPIO_2_M2F_17}
sd_mark_pins_unused -sd_name {Top_testbench} -pin_names {Top_0:GPIO_2_M2F_18}
sd_mark_pins_unused -sd_name {Top_testbench} -pin_names {Top_0:GPIO_2_M2F_19} 

