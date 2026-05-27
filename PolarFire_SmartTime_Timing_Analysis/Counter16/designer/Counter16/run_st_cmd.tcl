read_sdc -scenario "timing_analysis" -netlist "optimized" -pin_separator "/" -ignore_errors {C:/Microchip_Prj/Counter16/Counter16/designer/Counter16/timing_analysis.sdc}
set_options -analysis_scenario "timing_analysis" 
save
