# Microchip Technology Inc.
# Date: 2025-Oct-15 15:51:30
# This file was generated based on the following SDC source files:
#   C:/Microchip_Prj/Module2/PF-SoC/constraint/Top_derived_constraints.sdc
#   C:/Microchip_Prj/Module2/PF-SoC/constraint/user.sdc
#

create_clock -name {osc_rc160mhz} -period 5.86854 [ get_pins { PF_OSC_C0_0/PF_OSC_C0_0/I_OSC_160/CLK } ]
create_clock -name {REFCLK} -period 8 -waveform {0 4 } [ get_ports { REFCLK } ]
create_generated_clock -name {PF_CCC_C0_0/PF_CCC_C0_0/pll_inst_0/OUT0} -multiply_by 25 -divide_by 32 -source [ get_pins { PF_CCC_C0_0/PF_CCC_C0_0/pll_inst_0/REF_CLK_0 } ] -phase 0 [ get_pins { PF_CCC_C0_0/PF_CCC_C0_0/pll_inst_0/OUT0 } ]
set_clock_jitter 0.000309509 [ get_clocks { REFCLK } ]
set_clock_jitter 0.135 [ get_clocks { PF_CCC_C0_0/PF_CCC_C0_0/pll_inst_0/OUT0 } ]
set_clock_jitter 0.6 [ get_clocks { osc_rc160mhz } ]
