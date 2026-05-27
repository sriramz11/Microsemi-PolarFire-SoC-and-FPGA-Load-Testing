onerror {resume}
quietly WaveActivateNextPane {} 0
add wave -noupdate /Top_testbench/CLK_GEN_C0_0_CLK
add wave -noupdate /Top_testbench/RESET_GEN_C0_0_RESET
add wave -noupdate /Top_testbench/REFCLK_N_IN_POST_INV0_0
add wave -noupdate {/Top_testbench/Top_0/PFSOC_MSS_C0_0/MSS_INT_F2M[0]}
add wave -noupdate -divider {PF SoC Oscillator Signals}
add wave -noupdate /Top_testbench/Top_0/PF_OSC_C0_0/RCOSC_160MHZ_GL
add wave -noupdate -divider {PF SoC CCC Signals}
add wave -noupdate /Top_testbench/Top_0/PF_CCC_C0_0/REF_CLK_0
add wave -noupdate /Top_testbench/Top_0/PF_CCC_C0_0/OUT0_FABCLK_0
add wave -noupdate /Top_testbench/Top_0/PF_CCC_C0_0/PLL_LOCK_0
add wave -noupdate -divider {FIC_3 APB Master Signals}
add wave -noupdate /Top_testbench/Top_0/PFSOC_MSS_C0_0/FIC_3_PCLK
add wave -noupdate /Top_testbench/Top_0/PFSOC_MSS_C0_0/FIC_3_APB_M_PSTRB
add wave -noupdate /Top_testbench/Top_0/PFSOC_MSS_C0_0/FIC_3_APB_M_PADDR
add wave -noupdate /Top_testbench/Top_0/PFSOC_MSS_C0_0/FIC_3_APB_M_PRDATA
add wave -noupdate /Top_testbench/Top_0/PFSOC_MSS_C0_0/FIC_3_APB_M_PWDATA
add wave -noupdate /Top_testbench/Top_0/PFSOC_MSS_C0_0/FIC_3_APB_M_PENABLE
add wave -noupdate /Top_testbench/Top_0/PFSOC_MSS_C0_0/FIC_3_APB_M_PSEL
add wave -noupdate /Top_testbench/Top_0/PFSOC_MSS_C0_0/FIC_3_APB_M_PWRITE
add wave -noupdate /Top_testbench/Top_0/PFSOC_MSS_C0_0/FIC_3_APB_M_PREADY
add wave -noupdate /Top_testbench/Top_0/PFSOC_MSS_C0_0/FIC_3_APB_M_PSLVERR
add wave -noupdate -divider {CoreTimer signals}
add wave -noupdate /Top_testbench/Top_0/CoreTimer_C0_0/PRESETn
add wave -noupdate /Top_testbench/Top_0/CoreTimer_C0_0/PCLK
add wave -noupdate /Top_testbench/Top_0/CoreTimer_C0_0/PADDR
add wave -noupdate /Top_testbench/Top_0/CoreTimer_C0_0/PWDATA
add wave -noupdate /Top_testbench/Top_0/CoreTimer_C0_0/PRDATA
add wave -noupdate /Top_testbench/Top_0/CoreTimer_C0_0/PENABLE
add wave -noupdate /Top_testbench/Top_0/CoreTimer_C0_0/PSEL
add wave -noupdate /Top_testbench/Top_0/CoreTimer_C0_0/PWRITE
add wave -noupdate /Top_testbench/Top_0/CoreTimer_C0_0/CoreTimer_C0_0/Count
add wave -noupdate /Top_testbench/Top_0/CoreTimer_C0_0/TIMINT
TreeUpdate [SetDefaultTree]
WaveRestoreCursors {{Cursor 1} {4871715 ps} 0} {{Cursor 2} {4871715 ps} 0}
quietly wave cursor active 2
configure wave -namecolwidth 409
configure wave -valuecolwidth 100
configure wave -justifyvalue left
configure wave -signalnamewidth 0
configure wave -snapdistance 10
configure wave -datasetprefix 0
configure wave -rowmargin 4
configure wave -childrowmargin 2
configure wave -gridoffset 0
configure wave -gridperiod 1
configure wave -griddelta 40
configure wave -timeline 0
configure wave -timelineunits ns
update
WaveRestoreZoom {0 ps} {15750 ns}
