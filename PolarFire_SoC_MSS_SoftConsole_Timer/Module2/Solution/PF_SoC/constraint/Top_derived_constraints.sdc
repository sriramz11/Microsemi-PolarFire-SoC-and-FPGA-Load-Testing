# Microsemi Corp.
# Date: 2023-Dec-23 10:44:49
# This file was generated based on the following SDC source files:
#   C:/PF_SoC_Discovery_kit_lab_2023.2/PF_SoC/component/work/PF_CCC_C0/PF_CCC_C0_0/PF_CCC_C0_PF_CCC_C0_0_PF_CCC.sdc
#   C:/PF_SoC_Discovery_kit_lab_2023.2/PF_SoC/component/work/PFSOC_MSS_C0/PFSOC_MSS_C0.sdc
#   C:/Microchip/Libero_SoC_v2023.2/Designer/data/aPA5M/cores/constraints/osc_rc160mhz.sdc
# *** Any modifications to this file will be lost if derived constraints is re-run. ***
#

create_clock -name {osc_rc160mhz} -period 6.25 [ get_pins { PF_OSC_C0_0/PF_OSC_C0_0/I_OSC_160/CLK } ]
create_generated_clock -name {PF_CCC_C0_0/PF_CCC_C0_0/pll_inst_0/OUT0} -multiply_by 25 -divide_by 32 -source [ get_pins { PF_CCC_C0_0/PF_CCC_C0_0/pll_inst_0/REF_CLK_0 } ] -phase 0 [ get_pins { PF_CCC_C0_0/PF_CCC_C0_0/pll_inst_0/OUT0 } ]
