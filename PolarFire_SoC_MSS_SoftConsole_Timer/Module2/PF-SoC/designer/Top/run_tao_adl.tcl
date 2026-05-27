set_device -family {PolarFireSoC} -die {MPFS095T} -speed {-1}
read_adl {C:\Microchip_Prj\Module2\PF-SoC\designer\Top\Top.adl}
read_afl {C:\Microchip_Prj\Module2\PF-SoC\designer\Top\Top.afl}
map_netlist
read_sdc {C:\Microchip_Prj\Module2\PF-SoC\constraint\Top_derived_constraints.sdc}
read_sdc {C:\Microchip_Prj\Module2\PF-SoC\constraint\user.sdc}
check_constraints {C:\Microchip_Prj\Module2\PF-SoC\constraint\placer_sdc_errors.log}
estimate_jitter -report {C:\Microchip_Prj\Module2\PF-SoC\designer\Top\place_and_route_jitter_report.txt}
write_sdc -mode layout {C:\Microchip_Prj\Module2\PF-SoC\designer\Top\place_route.sdc}
