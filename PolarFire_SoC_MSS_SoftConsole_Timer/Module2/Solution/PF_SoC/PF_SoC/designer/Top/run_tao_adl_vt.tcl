set_device -family {PolarFireSoC} -die {MPFS095T} -speed {-1}
read_adl {C:\PF_SoC_Discovery_kit_lab_2023.2\PF_SoC\designer\Top\Top.adl}
read_afl {C:\PF_SoC_Discovery_kit_lab_2023.2\PF_SoC\designer\Top\Top.afl}
map_netlist
read_sdc {C:\PF_SoC_Discovery_kit_lab_2023.2\PF_SoC\constraint\Top_derived_constraints.sdc}
read_sdc {C:\PF_SoC_Discovery_kit_lab_2023.2\PF_SoC\constraint\user.sdc}
check_constraints {C:\PF_SoC_Discovery_kit_lab_2023.2\PF_SoC\constraint\timing_sdc_errors.log}
estimate_jitter -report {C:\PF_SoC_Discovery_kit_lab_2023.2\PF_SoC\designer\Top\timing_analysis_jitter_report.txt}
write_sdc -mode smarttime {C:\PF_SoC_Discovery_kit_lab_2023.2\PF_SoC\designer\Top\timing_analysis.sdc}
