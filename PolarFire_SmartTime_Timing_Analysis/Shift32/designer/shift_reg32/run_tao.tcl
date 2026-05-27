set_device -family {PolarFireSoC} -die {MPFS095T} -speed {-1}
read_verilog -mode system_verilog {C:\Microschip_Prj\2025\prj1\Shift32\hdl\shift_reg32.v}
set_top_level {shift_reg32}
map_netlist
check_constraints {C:\Microschip_Prj\2025\prj1\Shift32\constraint\synthesis_sdc_errors.log}
write_fdc {C:\Microschip_Prj\2025\prj1\Shift32\designer\shift_reg32\synthesis.fdc}
