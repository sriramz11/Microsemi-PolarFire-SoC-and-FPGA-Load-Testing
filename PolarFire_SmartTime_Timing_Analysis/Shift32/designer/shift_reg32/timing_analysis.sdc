# Microchip Technology Inc.
# Date: 2025-Oct-12 01:28:15
# This file was generated based on the following SDC source files:
#   C:/Microschip_Prj/2025/prj1/Shift32/constraint/user.sdc
#

create_clock -name {CLK} -period 0.4 -waveform {0 0.2 } [ get_ports { CLK } ]
set_clock_jitter 7.39125e-05 [ get_clocks { CLK } ]
