set_device -family {PolarFireSoC} -die {MPFS095T} -speed {-1}
read_verilog -mode system_verilog {C:\Microchip_Prj\Counter16\Counter16\hdl\Counter16.v}
set_top_level {Counter16}
map_netlist
check_constraints {C:\Microchip_Prj\Counter16\Counter16\constraint\synthesis_sdc_errors.log}
write_fdc {C:\Microchip_Prj\Counter16\Counter16\designer\Counter16\synthesis.fdc}
