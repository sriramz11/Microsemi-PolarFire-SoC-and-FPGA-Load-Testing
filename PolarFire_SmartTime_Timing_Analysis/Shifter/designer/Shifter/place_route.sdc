# Microchip Technology Inc.
# Date: 2025-Oct-12 02:58:48
# This file was generated based on the following SDC source files:
#   C:/Microschip_Prj/2025/prj1/Shifter/constraint/user.sdc
#

create_clock -name {CLK} -period 10 -waveform {0 5 } [ get_ports { clk } ]
set_clock_uncertainty 0.000348144 [ get_clocks { CLK } ]
set_clock_uncertainty -hold 0 -rise_from [ get_clocks { CLK } ] -rise_to [ get_clocks { CLK } ]
set_clock_uncertainty -hold 0 -fall_from [ get_clocks { CLK } ] -fall_to [ get_clocks { CLK } ]
