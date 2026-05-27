set_device -family {PolarFireSoC} -die {MPFS095T} -speed {-1}
read_adl {C:\Microchip_Prj\Module3\counter_polarfire\designer\counter_chain\counter_chain.adl}
read_afl {C:\Microchip_Prj\Module3\counter_polarfire\designer\counter_chain\counter_chain.afl}
map_netlist
read_sdc {C:\Microchip_Prj\Module3\counter_polarfire\constraint\user.sdc}
check_constraints {C:\Microchip_Prj\Module3\counter_polarfire\constraint\placer_sdc_errors.log}
estimate_jitter -report {C:\Microchip_Prj\Module3\counter_polarfire\designer\counter_chain\place_and_route_jitter_report.txt}
write_sdc -mode layout {C:\Microchip_Prj\Module3\counter_polarfire\designer\counter_chain\place_route.sdc}
