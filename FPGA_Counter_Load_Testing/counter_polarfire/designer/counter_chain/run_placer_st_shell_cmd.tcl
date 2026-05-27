read_sdc -scenario "place_and_route" -netlist "optimized" -pin_separator "/" -ignore_errors {C:/Microchip_Prj/Module3/counter_polarfire/designer/counter_chain/place_route.sdc}
set_options -tdpr_scenario "place_and_route" 
save
set_options -analysis_scenario "place_and_route"
report -type combinational_loops -format xml {C:\Microchip_Prj\Module3\counter_polarfire\designer\counter_chain\counter_chain_layout_combinational_loops.xml}
report -type slack {C:\Microchip_Prj\Module3\counter_polarfire\designer\counter_chain\pinslacks.txt}
set coverage [report \
    -type     constraints_coverage \
    -format   xml \
    -slacks   no \
    {C:\Microchip_Prj\Module3\counter_polarfire\designer\counter_chain\counter_chain_place_and_route_constraint_coverage.xml}]
set reportfile {C:\Microchip_Prj\Module3\counter_polarfire\designer\counter_chain\coverage_placeandroute}
set fp [open $reportfile w]
puts $fp $coverage
close $fp