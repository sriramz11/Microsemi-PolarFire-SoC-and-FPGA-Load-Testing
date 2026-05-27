set_device -family {PolarFireSoC} -die {MPFS095T} -speed {-1}
read_adl {C:\Microchip_Prj\Module3\counter_polarfire\designer\counter_chain\counter_chain.adl}
read_afl {C:\Microchip_Prj\Module3\counter_polarfire\designer\counter_chain\counter_chain.afl}
map_netlist
check_constraints {C:\Microchip_Prj\Module3\counter_polarfire\constraint\timing_sdc_errors.log}
estimate_jitter -report {C:\Microchip_Prj\Module3\counter_polarfire\designer\counter_chain\timing_analysis_jitter_report.txt}
write_sdc -mode smarttime {C:\Microchip_Prj\Module3\counter_polarfire\designer\counter_chain\timing_analysis.sdc}
