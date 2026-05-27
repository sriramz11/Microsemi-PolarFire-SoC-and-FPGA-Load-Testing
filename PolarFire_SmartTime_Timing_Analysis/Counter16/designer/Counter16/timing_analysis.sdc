# Microchip Technology Inc.
# Date: 2025-Oct-12 17:52:53
# This file was generated based on the following SDC source files:
#   C:/Microchip_Prj/Counter16/Counter16/constraint/COUNT16.sdc
#

create_clock -name {clk} -period 9.1 -waveform {0 4.55 } [ get_ports { clk } ]
set_input_delay 1 -min  -clock { clk } [ get_ports { en rst } ]
set_input_delay 2 -max  -clock { clk } [ get_ports { en rst } ]
set_output_delay -2.5  -clock { clk } [ all_outputs ]
set_clock_jitter 3.69562e-05 [ get_clocks { clk } ]
