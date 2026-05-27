set_device -family {PolarFireSoC} -die {MPFS095T} -speed {-1}
read_verilog -mode system_verilog {C:\Microchip_Prj\Module2\PF-SoC\component\work\CORERESET_PF_C0\CORERESET_PF_C0_0\core\corereset_pf.v}
read_verilog -mode system_verilog {C:\Microchip_Prj\Module2\PF-SoC\component\work\CORERESET_PF_C0\CORERESET_PF_C0.v}
read_verilog -mode system_verilog -lib COREAPB3_LIB {C:\Microchip_Prj\Module2\PF-SoC\component\Actel\DirectCore\CoreAPB3\4.2.100\rtl\vlog\core\coreapb3_muxptob3.v}
read_verilog -mode system_verilog -lib COREAPB3_LIB {C:\Microchip_Prj\Module2\PF-SoC\component\Actel\DirectCore\CoreAPB3\4.2.100\rtl\vlog\core\coreapb3_iaddr_reg.v}
read_verilog -mode system_verilog -lib COREAPB3_LIB {C:\Microchip_Prj\Module2\PF-SoC\component\Actel\DirectCore\CoreAPB3\4.2.100\rtl\vlog\core\coreapb3.v}
read_verilog -mode system_verilog {C:\Microchip_Prj\Module2\PF-SoC\component\work\CoreAPB3_C0\CoreAPB3_C0.v}
read_verilog -mode system_verilog -lib CORETIMER_LIB {C:\Microchip_Prj\Module2\PF-SoC\component\Actel\DirectCore\CoreTimer\2.0.103\rtl\vlog\core\coretimer.v}
read_verilog -mode system_verilog {C:\Microchip_Prj\Module2\PF-SoC\component\work\CoreTimer_C0\CoreTimer_C0.v}
read_verilog -mode system_verilog {C:\Microchip_Prj\Module2\PF-SoC\component\work\PFSOC_INIT_MONITOR_C0\PFSOC_INIT_MONITOR_C0_0\PFSOC_INIT_MONITOR_C0_PFSOC_INIT_MONITOR_C0_0_PFSOC_INIT_MONITOR.v}
read_verilog -mode system_verilog {C:\Microchip_Prj\Module2\PF-SoC\component\work\PFSOC_INIT_MONITOR_C0\PFSOC_INIT_MONITOR_C0.v}
read_verilog -mode system_verilog {C:\Microchip_Prj\Module2\PF-SoC\component\work\PFSOC_MSS_C0\PFSOC_MSS_C0.v}
read_verilog -mode system_verilog {C:\Microchip_Prj\Module2\PF-SoC\component\work\PF_CCC_C0\PF_CCC_C0_0\PF_CCC_C0_PF_CCC_C0_0_PF_CCC.v}
read_verilog -mode system_verilog {C:\Microchip_Prj\Module2\PF-SoC\component\work\PF_CCC_C0\PF_CCC_C0.v}
read_verilog -mode system_verilog {C:\Microchip_Prj\Module2\PF-SoC\component\work\PF_OSC_C0\PF_OSC_C0_0\PF_OSC_C0_PF_OSC_C0_0_PF_OSC.v}
read_verilog -mode system_verilog {C:\Microchip_Prj\Module2\PF-SoC\component\work\PF_OSC_C0\PF_OSC_C0.v}
read_verilog -mode system_verilog {C:\Microchip_Prj\Module2\PF-SoC\component\work\Top\Top.v}
set_top_level {Top}
map_netlist
read_sdc {C:\Microchip_Prj\Module2\PF-SoC\constraint\Top_derived_constraints.sdc}
read_sdc {C:\Microchip_Prj\Module2\PF-SoC\constraint\user.sdc}
check_constraints {C:\Microchip_Prj\Module2\PF-SoC\constraint\synthesis_sdc_errors.log}
write_fdc {C:\Microchip_Prj\Module2\PF-SoC\designer\Top\synthesis.fdc}
