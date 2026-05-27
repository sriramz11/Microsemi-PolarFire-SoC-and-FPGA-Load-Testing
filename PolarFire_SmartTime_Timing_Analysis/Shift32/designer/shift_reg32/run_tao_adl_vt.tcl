set_device -family {PolarFireSoC} -die {MPFS095T} -speed {-1}
read_adl {C:\Microschip_Prj\2025\prj1\Shift32\designer\shift_reg32\shift_reg32.adl}
read_afl {C:\Microschip_Prj\2025\prj1\Shift32\designer\shift_reg32\shift_reg32.afl}
map_netlist
read_sdc {C:\Microschip_Prj\2025\prj1\Shift32\constraint\user.sdc}
check_constraints {C:\Microschip_Prj\2025\prj1\Shift32\constraint\timing_sdc_errors.log}
estimate_jitter -report {C:\Microschip_Prj\2025\prj1\Shift32\designer\shift_reg32\timing_analysis_jitter_report.txt}
write_sdc -mode smarttime {C:\Microschip_Prj\2025\prj1\Shift32\designer\shift_reg32\timing_analysis.sdc}
