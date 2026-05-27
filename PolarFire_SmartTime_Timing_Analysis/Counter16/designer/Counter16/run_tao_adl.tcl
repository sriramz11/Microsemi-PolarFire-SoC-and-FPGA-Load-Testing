set_device -family {PolarFireSoC} -die {MPFS095T} -speed {-1}
read_adl {C:\Microchip_Prj\Counter16\Counter16\designer\Counter16\Counter16.adl}
read_afl {C:\Microchip_Prj\Counter16\Counter16\designer\Counter16\Counter16.afl}
map_netlist
read_sdc {C:\Microchip_Prj\Counter16\Counter16\constraint\COUNT16.sdc}
read_sdc {C:\Microchip_Prj\Counter16\Counter16\constraint\user.sdc}
check_constraints {C:\Microchip_Prj\Counter16\Counter16\constraint\placer_sdc_errors.log}
estimate_jitter -report {C:\Microchip_Prj\Counter16\Counter16\designer\Counter16\place_and_route_jitter_report.txt}
write_sdc -mode layout {C:\Microchip_Prj\Counter16\Counter16\designer\Counter16\place_route.sdc}
