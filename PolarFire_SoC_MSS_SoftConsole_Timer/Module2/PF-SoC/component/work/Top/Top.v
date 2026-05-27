//////////////////////////////////////////////////////////////////////
// Created by SmartDesign Wed Oct 15 15:38:33 2025
// Version: 2024.2 2024.2.0.13
//////////////////////////////////////////////////////////////////////

`timescale 1ns / 100ps

// Top
module Top(
    // Inputs
    EXT_RST_N,
    GPIO_2_F2M_30,
    GPIO_2_F2M_31,
    MMUART_1_RXD,
    MMUART_2_RXD_F2M,
    MMUART_4_RXD,
    REFCLK,
    REFCLK_N,
    // Outputs
    GPIO_2_M2F_16,
    GPIO_2_M2F_17,
    GPIO_2_M2F_18,
    GPIO_2_M2F_19,
    MMUART_1_TXD,
    MMUART_2_TXD_M2F,
    MMUART_4_TXD
);

//--------------------------------------------------------------------
// Input
//--------------------------------------------------------------------
input  EXT_RST_N;
input  GPIO_2_F2M_30;
input  GPIO_2_F2M_31;
input  MMUART_1_RXD;
input  MMUART_2_RXD_F2M;
input  MMUART_4_RXD;
input  REFCLK;
input  REFCLK_N;
//--------------------------------------------------------------------
// Output
//--------------------------------------------------------------------
output GPIO_2_M2F_16;
output GPIO_2_M2F_17;
output GPIO_2_M2F_18;
output GPIO_2_M2F_19;
output MMUART_1_TXD;
output MMUART_2_TXD_M2F;
output MMUART_4_TXD;
//--------------------------------------------------------------------
// Nets
//--------------------------------------------------------------------
wire          CoreAPB3_C0_0_APBmslave0_PENABLE;
wire   [31:0] CoreAPB3_C0_0_APBmslave0_PRDATA;
wire          CoreAPB3_C0_0_APBmslave0_PSELx;
wire   [31:0] CoreAPB3_C0_0_APBmslave0_PWDATA;
wire          CoreAPB3_C0_0_APBmslave0_PWRITE;
wire          CORERESET_PF_C0_0_FABRIC_RESET_N;
wire          CORERESET_PF_C0_0_PLL_POWERDOWN_B;
wire          CoreTimer_C0_0_TIMINT;
wire          EXT_RST_N;
wire          GPIO_2_F2M_30;
wire          GPIO_2_F2M_31;
wire          GPIO_2_M2F_16_net_0;
wire          GPIO_2_M2F_17_net_0;
wire          GPIO_2_M2F_18_net_0;
wire          GPIO_2_M2F_19_net_0;
wire          MMUART_1_RXD;
wire          MMUART_1_TXD_net_0;
wire          MMUART_2_RXD_F2M;
wire          MMUART_2_TXD_M2F_net_0;
wire          MMUART_4_RXD;
wire          MMUART_4_TXD_net_0;
wire          PF_CCC_C0_0_OUT0_FABCLK_0;
wire          PF_CCC_C0_0_PLL_LOCK_0;
wire          PF_OSC_C0_0_RCOSC_160MHZ_GL;
wire          PFSOC_INIT_MONITOR_C0_0_BANK_0_VDDI_STATUS;
wire          PFSOC_INIT_MONITOR_C0_0_DEVICE_INIT_DONE;
wire          PFSOC_INIT_MONITOR_C0_0_FABRIC_POR_N;
wire   [31:0] PFSOC_MSS_C0_0_FIC_3_APB_INITIATOR_PADDR;
wire          PFSOC_MSS_C0_0_FIC_3_APB_INITIATOR_PENABLE;
wire   [31:0] PFSOC_MSS_C0_0_FIC_3_APB_INITIATOR_PRDATA;
wire          PFSOC_MSS_C0_0_FIC_3_APB_INITIATOR_PREADY;
wire          PFSOC_MSS_C0_0_FIC_3_APB_INITIATOR_PSELx;
wire          PFSOC_MSS_C0_0_FIC_3_APB_INITIATOR_PSLVERR;
wire   [31:0] PFSOC_MSS_C0_0_FIC_3_APB_INITIATOR_PWDATA;
wire          PFSOC_MSS_C0_0_FIC_3_APB_INITIATOR_PWRITE;
wire          REFCLK;
wire          REFCLK_N;
wire          MMUART_1_TXD_net_1;
wire          MMUART_4_TXD_net_1;
wire          MMUART_2_TXD_M2F_net_1;
wire          GPIO_2_M2F_16_net_1;
wire          GPIO_2_M2F_19_net_1;
wire          GPIO_2_M2F_18_net_1;
wire          GPIO_2_M2F_17_net_1;
wire   [63:0] MSS_INT_F2M_net_0;
//--------------------------------------------------------------------
// TiedOff Nets
//--------------------------------------------------------------------
wire          VCC_net;
wire          GND_net;
wire   [63:1] MSS_INT_F2M_const_net_0;
//--------------------------------------------------------------------
// Bus Interface Nets Declarations - Unequal Pin Widths
//--------------------------------------------------------------------
wire   [31:0] CoreAPB3_C0_0_APBmslave0_PADDR;
wire   [4:2]  CoreAPB3_C0_0_APBmslave0_PADDR_0;
wire   [4:2]  CoreAPB3_C0_0_APBmslave0_PADDR_0_4to2;
//--------------------------------------------------------------------
// Constant assignments
//--------------------------------------------------------------------
assign VCC_net                 = 1'b1;
assign GND_net                 = 1'b0;
assign MSS_INT_F2M_const_net_0 = 63'h0000000000000000;
//--------------------------------------------------------------------
// Top level output port assignments
//--------------------------------------------------------------------
assign MMUART_1_TXD_net_1     = MMUART_1_TXD_net_0;
assign MMUART_1_TXD           = MMUART_1_TXD_net_1;
assign MMUART_4_TXD_net_1     = MMUART_4_TXD_net_0;
assign MMUART_4_TXD           = MMUART_4_TXD_net_1;
assign MMUART_2_TXD_M2F_net_1 = MMUART_2_TXD_M2F_net_0;
assign MMUART_2_TXD_M2F       = MMUART_2_TXD_M2F_net_1;
assign GPIO_2_M2F_16_net_1    = GPIO_2_M2F_16_net_0;
assign GPIO_2_M2F_16          = GPIO_2_M2F_16_net_1;
assign GPIO_2_M2F_19_net_1    = GPIO_2_M2F_19_net_0;
assign GPIO_2_M2F_19          = GPIO_2_M2F_19_net_1;
assign GPIO_2_M2F_18_net_1    = GPIO_2_M2F_18_net_0;
assign GPIO_2_M2F_18          = GPIO_2_M2F_18_net_1;
assign GPIO_2_M2F_17_net_1    = GPIO_2_M2F_17_net_0;
assign GPIO_2_M2F_17          = GPIO_2_M2F_17_net_1;
//--------------------------------------------------------------------
// Concatenation assignments
//--------------------------------------------------------------------
assign MSS_INT_F2M_net_0 = { 63'h0000000000000000 , CoreTimer_C0_0_TIMINT };
//--------------------------------------------------------------------
// Bus Interface Nets Assignments - Unequal Pin Widths
//--------------------------------------------------------------------
assign CoreAPB3_C0_0_APBmslave0_PADDR_0 = { CoreAPB3_C0_0_APBmslave0_PADDR_0_4to2 };
assign CoreAPB3_C0_0_APBmslave0_PADDR_0_4to2 = CoreAPB3_C0_0_APBmslave0_PADDR[4:2];

//--------------------------------------------------------------------
// Component instances
//--------------------------------------------------------------------
//--------CoreAPB3_C0
CoreAPB3_C0 CoreAPB3_C0_0(
        // Inputs
        .PADDR     ( PFSOC_MSS_C0_0_FIC_3_APB_INITIATOR_PADDR ),
        .PSEL      ( PFSOC_MSS_C0_0_FIC_3_APB_INITIATOR_PSELx ),
        .PENABLE   ( PFSOC_MSS_C0_0_FIC_3_APB_INITIATOR_PENABLE ),
        .PWRITE    ( PFSOC_MSS_C0_0_FIC_3_APB_INITIATOR_PWRITE ),
        .PWDATA    ( PFSOC_MSS_C0_0_FIC_3_APB_INITIATOR_PWDATA ),
        .PRDATAS0  ( CoreAPB3_C0_0_APBmslave0_PRDATA ),
        .PREADYS0  ( VCC_net ), // tied to 1'b1 from definition
        .PSLVERRS0 ( GND_net ), // tied to 1'b0 from definition
        // Outputs
        .PRDATA    ( PFSOC_MSS_C0_0_FIC_3_APB_INITIATOR_PRDATA ),
        .PREADY    ( PFSOC_MSS_C0_0_FIC_3_APB_INITIATOR_PREADY ),
        .PSLVERR   ( PFSOC_MSS_C0_0_FIC_3_APB_INITIATOR_PSLVERR ),
        .PADDRS    ( CoreAPB3_C0_0_APBmslave0_PADDR ),
        .PSELS0    ( CoreAPB3_C0_0_APBmslave0_PSELx ),
        .PENABLES  ( CoreAPB3_C0_0_APBmslave0_PENABLE ),
        .PWRITES   ( CoreAPB3_C0_0_APBmslave0_PWRITE ),
        .PWDATAS   ( CoreAPB3_C0_0_APBmslave0_PWDATA ) 
        );

//--------CORERESET_PF_C0
CORERESET_PF_C0 CORERESET_PF_C0_0(
        // Inputs
        .CLK                ( PF_CCC_C0_0_OUT0_FABCLK_0 ),
        .EXT_RST_N          ( EXT_RST_N ),
        .BANK_x_VDDI_STATUS ( PFSOC_INIT_MONITOR_C0_0_BANK_0_VDDI_STATUS ),
        .BANK_y_VDDI_STATUS ( VCC_net ),
        .PLL_LOCK           ( PF_CCC_C0_0_PLL_LOCK_0 ),
        .SS_BUSY            ( GND_net ),
        .INIT_DONE          ( PFSOC_INIT_MONITOR_C0_0_DEVICE_INIT_DONE ),
        .FF_US_RESTORE      ( GND_net ),
        .FPGA_POR_N         ( PFSOC_INIT_MONITOR_C0_0_FABRIC_POR_N ),
        // Outputs
        .PLL_POWERDOWN_B    ( CORERESET_PF_C0_0_PLL_POWERDOWN_B ),
        .FABRIC_RESET_N     ( CORERESET_PF_C0_0_FABRIC_RESET_N ) 
        );

//--------CoreTimer_C0
CoreTimer_C0 CoreTimer_C0_0(
        // Inputs
        .PCLK    ( PF_CCC_C0_0_OUT0_FABCLK_0 ),
        .PRESETn ( CORERESET_PF_C0_0_FABRIC_RESET_N ),
        .PSEL    ( CoreAPB3_C0_0_APBmslave0_PSELx ),
        .PENABLE ( CoreAPB3_C0_0_APBmslave0_PENABLE ),
        .PADDR   ( CoreAPB3_C0_0_APBmslave0_PADDR_0 ),
        .PWRITE  ( CoreAPB3_C0_0_APBmslave0_PWRITE ),
        .PWDATA  ( CoreAPB3_C0_0_APBmslave0_PWDATA ),
        // Outputs
        .TIMINT  ( CoreTimer_C0_0_TIMINT ),
        .PRDATA  ( CoreAPB3_C0_0_APBmslave0_PRDATA ) 
        );

//--------PF_CCC_C0
PF_CCC_C0 PF_CCC_C0_0(
        // Inputs
        .REF_CLK_0         ( PF_OSC_C0_0_RCOSC_160MHZ_GL ),
        .PLL_POWERDOWN_N_0 ( CORERESET_PF_C0_0_PLL_POWERDOWN_B ),
        // Outputs
        .OUT0_FABCLK_0     ( PF_CCC_C0_0_OUT0_FABCLK_0 ),
        .PLL_LOCK_0        ( PF_CCC_C0_0_PLL_LOCK_0 ) 
        );

//--------PF_OSC_C0
PF_OSC_C0 PF_OSC_C0_0(
        // Outputs
        .RCOSC_160MHZ_GL ( PF_OSC_C0_0_RCOSC_160MHZ_GL ) 
        );

//--------PFSOC_INIT_MONITOR_C0
PFSOC_INIT_MONITOR_C0 PFSOC_INIT_MONITOR_C0_0(
        // Outputs
        .FABRIC_POR_N               ( PFSOC_INIT_MONITOR_C0_0_FABRIC_POR_N ),
        .PCIE_INIT_DONE             (  ),
        .USRAM_INIT_DONE            (  ),
        .SRAM_INIT_DONE             (  ),
        .DEVICE_INIT_DONE           ( PFSOC_INIT_MONITOR_C0_0_DEVICE_INIT_DONE ),
        .BANK_0_VDDI_STATUS         ( PFSOC_INIT_MONITOR_C0_0_BANK_0_VDDI_STATUS ),
        .XCVR_INIT_DONE             (  ),
        .USRAM_INIT_FROM_SNVM_DONE  (  ),
        .USRAM_INIT_FROM_UPROM_DONE (  ),
        .USRAM_INIT_FROM_SPI_DONE   (  ),
        .SRAM_INIT_FROM_SNVM_DONE   (  ),
        .SRAM_INIT_FROM_UPROM_DONE  (  ),
        .SRAM_INIT_FROM_SPI_DONE    (  ),
        .AUTOCALIB_DONE             (  ) 
        );

//--------PFSOC_MSS_C0
PFSOC_MSS_C0 PFSOC_MSS_C0_0(
        // Inputs
        .FIC_3_PCLK          ( PF_CCC_C0_0_OUT0_FABCLK_0 ),
        .FIC_3_APB_M_PRDATA  ( PFSOC_MSS_C0_0_FIC_3_APB_INITIATOR_PRDATA ),
        .FIC_3_APB_M_PREADY  ( PFSOC_MSS_C0_0_FIC_3_APB_INITIATOR_PREADY ),
        .FIC_3_APB_M_PSLVERR ( PFSOC_MSS_C0_0_FIC_3_APB_INITIATOR_PSLVERR ),
        .MMUART_2_RXD_F2M    ( MMUART_2_RXD_F2M ),
        .GPIO_2_F2M_31       ( GPIO_2_F2M_31 ),
        .GPIO_2_F2M_30       ( GPIO_2_F2M_30 ),
        .MSS_INT_F2M         ( MSS_INT_F2M_net_0 ),
        .MSS_RESET_N_F2M     ( CORERESET_PF_C0_0_FABRIC_RESET_N ),
        .MMUART_1_RXD        ( MMUART_1_RXD ),
        .MMUART_4_RXD        ( MMUART_4_RXD ),
        .REFCLK              ( REFCLK ),
        .REFCLK_N            ( REFCLK_N ),
        // Outputs
        .FIC_3_DLL_LOCK_M2F  (  ),
        .FIC_3_APB_M_PSEL    ( PFSOC_MSS_C0_0_FIC_3_APB_INITIATOR_PSELx ),
        .FIC_3_APB_M_PADDR   ( PFSOC_MSS_C0_0_FIC_3_APB_INITIATOR_PADDR ),
        .FIC_3_APB_M_PWRITE  ( PFSOC_MSS_C0_0_FIC_3_APB_INITIATOR_PWRITE ),
        .FIC_3_APB_M_PENABLE ( PFSOC_MSS_C0_0_FIC_3_APB_INITIATOR_PENABLE ),
        .FIC_3_APB_M_PSTRB   (  ),
        .FIC_3_APB_M_PWDATA  ( PFSOC_MSS_C0_0_FIC_3_APB_INITIATOR_PWDATA ),
        .MMUART_2_TXD_M2F    ( MMUART_2_TXD_M2F_net_0 ),
        .GPIO_2_M2F_19       ( GPIO_2_M2F_19_net_0 ),
        .GPIO_2_M2F_18       ( GPIO_2_M2F_18_net_0 ),
        .GPIO_2_M2F_17       ( GPIO_2_M2F_17_net_0 ),
        .GPIO_2_M2F_16       ( GPIO_2_M2F_16_net_0 ),
        .MSS_INT_M2F         (  ),
        .PLL_CPU_LOCK_M2F    (  ),
        .MSS_RESET_N_M2F     (  ),
        .MMUART_1_TXD        ( MMUART_1_TXD_net_0 ),
        .MMUART_4_TXD        ( MMUART_4_TXD_net_0 ) 
        );


endmodule
