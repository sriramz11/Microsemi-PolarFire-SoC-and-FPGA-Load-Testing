set_device -family {PolarFireSoC} -die {MPFS025T} -speed {-1}
read_verilog -mode system_verilog {C:\Microschip_Prj\2025\prj1\Shifter\hdl\Shifter.v}
set_top_level {Shifter}
map_netlist
check_constraints {C:\Microschip_Prj\2025\prj1\Shifter\constraint\synthesis_sdc_errors.log}
write_fdc {C:\Microschip_Prj\2025\prj1\Shifter\designer\Shifter\synthesis.fdc}
