# Microsemi Tcl Script for the Introduction to PolarFire SoC Training Class
# Updated for Libero 2023.2
# File PF_SoC_Discovery_kit_lab_smartdesign_connections.tcl
# December 23, 2023

sd_connect_pins -sd_name {Top} -pin_names {"PF_OSC_C0_0:RCOSC_160MHZ_GL" "PF_CCC_C0_0:REF_CLK_0"} 
sd_connect_pins -sd_name {Top} -pin_names {"PF_CCC_C0_0:OUT0_FABCLK_0" "CORERESET_PF_C0_0:CLK"} 
sd_connect_pins -sd_name {Top} -pin_names {"PF_CCC_C0_0:PLL_LOCK_0" "CORERESET_PF_C0_0:PLL_LOCK"} 
sd_connect_pins -sd_name {Top} -pin_names {"PFSOC_INIT_MONITOR_C0_0:FABRIC_POR_N" "CORERESET_PF_C0_0:FPGA_POR_N"} 
sd_connect_pins -sd_name {Top} -pin_names {"PFSOC_INIT_MONITOR_C0_0:DEVICE_INIT_DONE" "CORERESET_PF_C0_0:INIT_DONE"} 
sd_connect_pins_to_constant -sd_name {Top} -pin_names {CORERESET_PF_C0_0:BANK_y_VDDI_STATUS} -value {VCC} 
sd_connect_pins_to_constant -sd_name {Top} -pin_names {CORERESET_PF_C0_0:FF_US_RESTORE} -value {GND} 
sd_connect_pins_to_constant -sd_name {Top} -pin_names {CORERESET_PF_C0_0:SS_BUSY} -value {GND} 
sd_connect_pins -sd_name {Top} -pin_names {"CORERESET_PF_C0_0:PLL_POWERDOWN_B" "PF_CCC_C0_0:PLL_POWERDOWN_N_0"} 
sd_connect_pins -sd_name {Top} -pin_names {"CORERESET_PF_C0_0:FABRIC_RESET_N" "PFSOC_MSS_C0_0:MSS_RESET_N_F2M"} 
sd_connect_pin_to_port -sd_name {Top} -pin_name {CORERESET_PF_C0_0:EXT_RST_N} -port_name {} 
sd_connect_pins -sd_name {Top} -pin_names {"PF_CCC_C0_0:OUT0_FABCLK_0" "PFSOC_MSS_C0_0:FIC_3_PCLK"} 
sd_connect_pins -sd_name {Top} -pin_names {"PFSOC_MSS_C0_0:FIC_3_APB_INITIATOR" "CoreAPB3_C0_0:APB3mmaster"} 
sd_connect_pins -sd_name {Top} -pin_names {"CoreAPB3_C0_0:APBmslave0" "CoreTimer_C0_0:APBslave"} 
sd_connect_pins -sd_name {Top} -pin_names {"PF_CCC_C0_0:OUT0_FABCLK_0" "CoreTimer_C0_0:PCLK"} 
sd_connect_pins -sd_name {Top} -pin_names {"CORERESET_PF_C0_0:FABRIC_RESET_N" "CoreTimer_C0_0:PRESETn"} 
sd_connect_pins -sd_name {Top} -pin_names {"CORERESET_PF_C0_0:BANK_x_VDDI_STATUS" "PFSOC_INIT_MONITOR_C0_0:BANK_0_VDDI_STATUS"} 
sd_create_pin_slices -sd_name {Top} -pin_name {PFSOC_MSS_C0_0:MSS_INT_F2M} -pin_slices {"[63:1]"} 
sd_create_pin_slices -sd_name {Top} -pin_name {PFSOC_MSS_C0_0:MSS_INT_F2M} -pin_slices {"[0:0]"} 
sd_connect_pins -sd_name {Top} -pin_names {"CoreTimer_C0_0:TIMINT" "PFSOC_MSS_C0_0:MSS_INT_F2M[0]"} 
sd_connect_pins_to_constant -sd_name {Top} -pin_names {PFSOC_MSS_C0_0:MSS_INT_F2M[63:1]} -value {GND}
sd_mark_pins_unused -sd_name {Top} -pin_names {PFSOC_MSS_C0_0:FIC_3_DLL_LOCK_M2F}  
sd_mark_pins_unused -sd_name {Top} -pin_names {PFSOC_MSS_C0_0:MSS_INT_M2F} 
sd_mark_pins_unused -sd_name {Top} -pin_names {PFSOC_MSS_C0_0:PLL_CPU_LOCK_M2F} 
sd_mark_pins_unused -sd_name {Top} -pin_names {PFSOC_MSS_C0_0:MSS_RESET_N_M2F} 
sd_mark_pins_unused -sd_name {Top} -pin_names {PFSOC_MSS_C0_0:FIC_3_APB_M_PSTRB} 
sd_mark_pins_unused -sd_name {Top} -pin_names {PFSOC_INIT_MONITOR_C0_0:AUTOCALIB_DONE} 
sd_mark_pins_unused -sd_name {Top} -pin_names {PFSOC_INIT_MONITOR_C0_0:PCIE_INIT_DONE} 
sd_mark_pins_unused -sd_name {Top} -pin_names {PFSOC_INIT_MONITOR_C0_0:USRAM_INIT_DONE} 
sd_mark_pins_unused -sd_name {Top} -pin_names {PFSOC_INIT_MONITOR_C0_0:SRAM_INIT_DONE} 
sd_mark_pins_unused -sd_name {Top} -pin_names {PFSOC_INIT_MONITOR_C0_0:XCVR_INIT_DONE} 
sd_mark_pins_unused -sd_name {Top} -pin_names {PFSOC_INIT_MONITOR_C0_0:USRAM_INIT_FROM_SNVM_DONE} 
sd_mark_pins_unused -sd_name {Top} -pin_names {PFSOC_INIT_MONITOR_C0_0:USRAM_INIT_FROM_UPROM_DONE} 
sd_mark_pins_unused -sd_name {Top} -pin_names {PFSOC_INIT_MONITOR_C0_0:USRAM_INIT_FROM_SPI_DONE} 
sd_mark_pins_unused -sd_name {Top} -pin_names {PFSOC_INIT_MONITOR_C0_0:SRAM_INIT_FROM_SNVM_DONE} 
sd_mark_pins_unused -sd_name {Top} -pin_names {PFSOC_INIT_MONITOR_C0_0:SRAM_INIT_FROM_UPROM_DONE} 
sd_mark_pins_unused -sd_name {Top} -pin_names {PFSOC_INIT_MONITOR_C0_0:SRAM_INIT_FROM_SPI_DONE} 
sd_connect_pin_to_port -sd_name {Top} -pin_name {PFSOC_MSS_C0_0:MMUART_2_RXD_F2M} -port_name {}  
sd_connect_pin_to_port -sd_name {Top} -pin_name {PFSOC_MSS_C0_0:MMUART_2_TXD_M2F} -port_name {} 
sd_connect_pin_to_port -sd_name {Top} -pin_name {PFSOC_MSS_C0_0:GPIO_2_M2F_16} -port_name {} 
sd_connect_pin_to_port -sd_name {Top} -pin_name {PFSOC_MSS_C0_0:GPIO_2_M2F_19} -port_name {} 
sd_connect_pin_to_port -sd_name {Top} -pin_name {PFSOC_MSS_C0_0:GPIO_2_M2F_18} -port_name {} 
sd_connect_pin_to_port -sd_name {Top} -pin_name {PFSOC_MSS_C0_0:GPIO_2_M2F_17} -port_name {} 
sd_connect_pin_to_port -sd_name {Top} -pin_name {PFSOC_MSS_C0_0:GPIO_2_F2M_30} -port_name {} 
sd_connect_pin_to_port -sd_name {Top} -pin_name {PFSOC_MSS_C0_0:GPIO_2_F2M_31} -port_name {} 

save_smartdesign -sd_name {Top} 
