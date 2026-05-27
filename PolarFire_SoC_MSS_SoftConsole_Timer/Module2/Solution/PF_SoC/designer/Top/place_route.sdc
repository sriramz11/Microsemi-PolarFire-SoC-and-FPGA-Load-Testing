# Microsemi Corp.
# Date: 2023-Dec-23 10:47:48
# This file was generated based on the following SDC source files:
#   C:/PF_SoC_Discovery_kit_lab_2023.2/PF_SoC/constraint/Top_derived_constraints.sdc
#   C:/PF_SoC_Discovery_kit_lab_2023.2/PF_SoC/constraint/user.sdc
#

create_clock -name {osc_rc160mhz} -period 6.25 [ get_pins { PF_OSC_C0_0/PF_OSC_C0_0/I_OSC_160/CLK } ]
create_clock -name {REFCLK} -period 8 -waveform {0 4 } [ get_ports { REFCLK } ]
create_generated_clock -name {PF_CCC_C0_0/PF_CCC_C0_0/pll_inst_0/OUT0} -multiply_by 25 -divide_by 32 -source [ get_pins { PF_CCC_C0_0/PF_CCC_C0_0/pll_inst_0/REF_CLK_0 } ] -phase 0 [ get_pins { PF_CCC_C0_0/PF_CCC_C0_0/pll_inst_0/OUT0 } ]
set_clock_uncertainty 0.135 [ get_clocks { PF_CCC_C0_0/PF_CCC_C0_0/pll_inst_0/OUT0 } ]
set_clock_uncertainty -hold 0 -rise_from [ get_clocks { PF_CCC_C0_0/PF_CCC_C0_0/pll_inst_0/OUT0 } ] -rise_to [ get_clocks { PF_CCC_C0_0/PF_CCC_C0_0/pll_inst_0/OUT0 } ]
set_clock_uncertainty -hold 0 -fall_from [ get_clocks { PF_CCC_C0_0/PF_CCC_C0_0/pll_inst_0/OUT0 } ] -fall_to [ get_clocks { PF_CCC_C0_0/PF_CCC_C0_0/pll_inst_0/OUT0 } ]
set_clock_uncertainty 0.000309509 [ get_clocks { REFCLK } ]
set_clock_uncertainty -hold 0 -rise_from [ get_clocks { REFCLK } ] -rise_to [ get_clocks { REFCLK } ]
set_clock_uncertainty -hold 0 -fall_from [ get_clocks { REFCLK } ] -fall_to [ get_clocks { REFCLK } ]
set_clock_uncertainty 0.6 [ get_clocks { osc_rc160mhz } ]
set_clock_uncertainty -hold 0 -rise_from [ get_clocks { osc_rc160mhz } ] -rise_to [ get_clocks { osc_rc160mhz } ]
set_clock_uncertainty -hold 0 -fall_from [ get_clocks { osc_rc160mhz } ] -fall_to [ get_clocks { osc_rc160mhz } ]
