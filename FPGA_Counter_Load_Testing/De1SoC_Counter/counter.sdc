## Generated SDC file "counter.sdc"

## Copyright (C) 2018  Intel Corporation. All rights reserved.
## Your use of Intel Corporation's design tools, logic functions 
## and other software and tools, and its AMPP partner logic 
## functions, and any output files from any of the foregoing 
## (including device programming or simulation files), and any 
## associated documentation or information are expressly subject 
## to the terms and conditions of the Intel Program License 
## Subscription Agreement, the Intel Quartus Prime License Agreement,
## the Intel FPGA IP License Agreement, or other applicable license
## agreement, including, without limitation, that your use is for
## the sole purpose of programming logic devices manufactured by
## Intel and sold by Intel or its authorized distributors.  Please
## refer to the applicable agreement for further details.


## VENDOR  "Altera"
## PROGRAM "Quartus Prime"
## VERSION "Version 18.1.0 Build 625 09/12/2018 SJ Lite Edition"

## DATE    "Sun Oct 26 21:06:49 2025"

##
## DEVICE  "5CSEMA5F31C6"
##


#**************************************************************
# Time Information
#**************************************************************

set_time_format -unit ns -decimal_places 3



#**************************************************************
# Create Clock
#**************************************************************

create_clock -name {clk1} -period 220.000 -waveform { 0.000 110.000 } [get_ports {CLK_IN}]


#**************************************************************
# Create Generated Clock
#**************************************************************



#**************************************************************
# Set Clock Latency
#**************************************************************



#**************************************************************
# Set Clock Uncertainty
#**************************************************************

set_clock_uncertainty -rise_from [get_clocks {clk1}] -rise_to [get_clocks {clk1}] -setup 0.170  
set_clock_uncertainty -rise_from [get_clocks {clk1}] -rise_to [get_clocks {clk1}] -hold 0.060  
set_clock_uncertainty -rise_from [get_clocks {clk1}] -fall_to [get_clocks {clk1}] -setup 0.170  
set_clock_uncertainty -rise_from [get_clocks {clk1}] -fall_to [get_clocks {clk1}] -hold 0.060  
set_clock_uncertainty -fall_from [get_clocks {clk1}] -rise_to [get_clocks {clk1}] -setup 0.170  
set_clock_uncertainty -fall_from [get_clocks {clk1}] -rise_to [get_clocks {clk1}] -hold 0.060  
set_clock_uncertainty -fall_from [get_clocks {clk1}] -fall_to [get_clocks {clk1}] -setup 0.170  
set_clock_uncertainty -fall_from [get_clocks {clk1}] -fall_to [get_clocks {clk1}] -hold 0.060  


#**************************************************************
# Set Input Delay
#**************************************************************

set_input_delay -add_delay -max -clock [get_clocks {clk1}]  3.000 [get_ports {RESET_N}]
set_input_delay -add_delay -min -clock [get_clocks {clk1}]  2.000 [get_ports {RESET_N}]


#**************************************************************
# Set Output Delay
#**************************************************************

set_output_delay -add_delay -max -clock [get_clocks {clk1}]  2.000 [get_ports {LAST_TC}]
set_output_delay -add_delay -min -clock [get_clocks {clk1}]  1.000 [get_ports {LAST_TC}]
set_output_delay -add_delay -max -clock [get_clocks {clk1}]  2.000 [get_ports {LED_OUT[0]}]
set_output_delay -add_delay -min -clock [get_clocks {clk1}]  1.000 [get_ports {LED_OUT[0]}]
set_output_delay -add_delay -max -clock [get_clocks {clk1}]  2.000 [get_ports {LED_OUT[1]}]
set_output_delay -add_delay -min -clock [get_clocks {clk1}]  1.000 [get_ports {LED_OUT[1]}]
set_output_delay -add_delay -max -clock [get_clocks {clk1}]  2.000 [get_ports {LED_OUT[2]}]
set_output_delay -add_delay -min -clock [get_clocks {clk1}]  1.000 [get_ports {LED_OUT[2]}]
set_output_delay -add_delay -max -clock [get_clocks {clk1}]  2.000 [get_ports {LED_OUT[3]}]
set_output_delay -add_delay -min -clock [get_clocks {clk1}]  1.000 [get_ports {LED_OUT[3]}]
set_output_delay -add_delay -max -clock [get_clocks {clk1}]  2.000 [get_ports {LED_OUT[4]}]
set_output_delay -add_delay -min -clock [get_clocks {clk1}]  1.000 [get_ports {LED_OUT[4]}]
set_output_delay -add_delay -max -clock [get_clocks {clk1}]  2.000 [get_ports {LED_OUT[5]}]
set_output_delay -add_delay -min -clock [get_clocks {clk1}]  1.000 [get_ports {LED_OUT[5]}]
set_output_delay -add_delay -max -clock [get_clocks {clk1}]  2.000 [get_ports {LED_OUT[6]}]
set_output_delay -add_delay -min -clock [get_clocks {clk1}]  1.000 [get_ports {LED_OUT[6]}]
set_output_delay -add_delay -max -clock [get_clocks {clk1}]  2.000 [get_ports {LED_OUT[7]}]
set_output_delay -add_delay -min -clock [get_clocks {clk1}]  1.000 [get_ports {LED_OUT[7]}]
set_output_delay -add_delay -max -clock [get_clocks {clk1}]  2.000 [get_ports {LED_OUT[8]}]
set_output_delay -add_delay -min -clock [get_clocks {clk1}]  1.000 [get_ports {LED_OUT[8]}]
set_output_delay -add_delay -max -clock [get_clocks {clk1}]  2.000 [get_ports {LED_OUT[9]}]
set_output_delay -add_delay -min -clock [get_clocks {clk1}]  1.000 [get_ports {LED_OUT[9]}]
set_output_delay -add_delay -max -clock [get_clocks {clk1}]  2.000 [get_ports {LED_OUT[10]}]
set_output_delay -add_delay -min -clock [get_clocks {clk1}]  1.000 [get_ports {LED_OUT[10]}]
set_output_delay -add_delay -max -clock [get_clocks {clk1}]  2.000 [get_ports {LED_OUT[11]}]
set_output_delay -add_delay -min -clock [get_clocks {clk1}]  1.000 [get_ports {LED_OUT[11]}]
set_output_delay -add_delay -max -clock [get_clocks {clk1}]  2.000 [get_ports {LED_OUT[12]}]
set_output_delay -add_delay -min -clock [get_clocks {clk1}]  1.000 [get_ports {LED_OUT[12]}]
set_output_delay -add_delay -max -clock [get_clocks {clk1}]  2.000 [get_ports {LED_OUT[13]}]
set_output_delay -add_delay -min -clock [get_clocks {clk1}]  1.000 [get_ports {LED_OUT[13]}]
set_output_delay -add_delay -max -clock [get_clocks {clk1}]  2.000 [get_ports {LED_OUT[14]}]
set_output_delay -add_delay -min -clock [get_clocks {clk1}]  1.000 [get_ports {LED_OUT[14]}]
set_output_delay -add_delay -max -clock [get_clocks {clk1}]  2.000 [get_ports {LED_OUT[15]}]
set_output_delay -add_delay -min -clock [get_clocks {clk1}]  1.000 [get_ports {LED_OUT[15]}]


#**************************************************************
# Set Clock Groups
#**************************************************************



#**************************************************************
# Set False Path
#**************************************************************



#**************************************************************
# Set Multicycle Path
#**************************************************************



#**************************************************************
# Set Maximum Delay
#**************************************************************



#**************************************************************
# Set Minimum Delay
#**************************************************************



#**************************************************************
# Set Input Transition
#**************************************************************

