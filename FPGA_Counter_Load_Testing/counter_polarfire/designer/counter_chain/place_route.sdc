# Microchip Technology Inc.
# Date: 2025-Oct-26 17:18:56
# This file was generated based on the following SDC source files:
#   C:/Microchip_Prj/Module3/counter_polarfire/constraint/user.sdc
#

create_clock -name {CLK} -period 20 -waveform {0 10 } [ get_ports { CLK_IN } ]
set_clock_uncertainty 0.119448 [ get_clocks { CLK } ]
set_clock_uncertainty -hold 0 -rise_from [ get_clocks { CLK } ] -rise_to [ get_clocks { CLK } ]
set_clock_uncertainty -hold 0 -fall_from [ get_clocks { CLK } ] -fall_to [ get_clocks { CLK } ]
