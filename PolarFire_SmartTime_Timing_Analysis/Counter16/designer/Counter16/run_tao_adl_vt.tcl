set_device -family {PolarFireSoC} -die {MPFS095T} -speed {-1}
read_adl {C:\Microchip_Prj\Counter16\Counter16\designer\Counter16\Counter16.adl}
read_afl {C:\Microchip_Prj\Counter16\Counter16\designer\Counter16\Counter16.afl}
map_netlist
read_sdc {C:\Microchip_Prj\Counter16\Counter16\constraint\COUNT16.sdc}
check_constraints {C:\Microchip_Prj\Counter16\Counter16\constraint\timing_sdc_errors.log}
estimate_jitter -report {C:\Microchip_Prj\Counter16\Counter16\designer\Counter16\timing_analysis_jitter_report.txt}
write_sdc -mode smarttime {C:\Microchip_Prj\Counter16\Counter16\designer\Counter16\timing_analysis.sdc}
