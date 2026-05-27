set_device -family {PolarFireSoC} -die {MPFS025T} -speed {-1}
read_adl {C:\Microschip_Prj\2025\prj1\Shifter\designer\Shifter\Shifter.adl}
read_afl {C:\Microschip_Prj\2025\prj1\Shifter\designer\Shifter\Shifter.afl}
map_netlist
read_sdc {C:\Microschip_Prj\2025\prj1\Shifter\constraint\user.sdc}
check_constraints {C:\Microschip_Prj\2025\prj1\Shifter\constraint\placer_sdc_errors.log}
estimate_jitter -report {C:\Microschip_Prj\2025\prj1\Shifter\designer\Shifter\place_and_route_jitter_report.txt}
write_sdc -mode layout {C:\Microschip_Prj\2025\prj1\Shifter\designer\Shifter\place_route.sdc}
