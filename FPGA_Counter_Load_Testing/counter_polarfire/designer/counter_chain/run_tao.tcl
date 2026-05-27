set_device -family {PolarFireSoC} -die {MPFS095T} -speed {-1}
read_verilog -mode system_verilog {C:\Microchip_Prj\Module3\counter_polarfire\hdl\counter.v}
read_verilog -mode system_verilog {C:\Microchip_Prj\Module3\counter_polarfire\hdl\counter_chain.v}
set_top_level {counter_chain}
map_netlist
check_constraints {C:\Microchip_Prj\Module3\counter_polarfire\constraint\synthesis_sdc_errors.log}
write_fdc {C:\Microchip_Prj\Module3\counter_polarfire\designer\counter_chain\synthesis.fdc}
