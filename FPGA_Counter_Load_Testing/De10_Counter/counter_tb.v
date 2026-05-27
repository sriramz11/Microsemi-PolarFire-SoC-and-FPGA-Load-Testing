// File: counter_tb.v
// This testbench verifies the counter.v module.

`timescale 1ns / 1ps

module counter_tb;

    // --- Testbench Signals ---
    reg           CP_tb;
    reg           SR_tb;
    reg  [15:0]   P_tb;
    reg           PE_tb;
    reg           CEP_tb;
    reg           CET_tb;
    wire [15:0]   Q_tb;
    wire          TC_tb;

    // --- Instantiate the Counter (Device Under Test) ---
    counter UUT (
        .CP(CP_tb),
        .SR(SR_tb),
        .P(P_tb),
        .PE(PE_tb),
        .CEP(CEP_tb),
        .CET(CET_tb),
        .Q(Q_tb),
        .TC(TC_tb)
    );

    // --- Clock Generator ---
    // Create a 10ns clock (100 MHz)
    initial begin
        CP_tb = 0;
        forever #5 CP_tb = ~CP_tb;
    end

    // --- Test Sequence ---
    initial begin
        $display("Starting Testbench...");
        
        // 1. Initialize all inputs
        SR_tb  = 1'b0; // Assert Reset
        P_tb   = 16'hAAAA;
        PE_tb  = 1'b1; // De-assert Load
        CEP_tb = 1'b0; // Disable count
        CET_tb = 1'b0; // Disable count

        // 2. Test Synchronous Reset
        @(posedge CP_tb);
        @(posedge CP_tb);
        $display("Time %t: Releasing Reset", $time);
        SR_tb = 1'b1; // Release Reset

        // 3. Test Parallel Load
        @(posedge CP_tb);
        $display("Time %t: Asserting Parallel Load", $time);
        P_tb  = 16'hABCD;
        PE_tb = 1'b0; // Assert Load
        @(posedge CP_tb);
        PE_tb = 1'b1; // De-assert Load
        
        // 4. Test Count Enable
        @(posedge CP_tb);
        $display("Time %t: Enabling Count", $time);
        CEP_tb = 1'b1;
        CET_tb = 1'b1;
        
        // Wait for 10 counts
        repeat (10) @(posedge CP_tb);
        
        // 5. Test Count Disable (Hold)
        $display("Time %t: Disabling Count (CEP)", $time);
        CEP_tb = 1'b0; // Disable count
        
        // Wait 5 cycles, Q should not change
        repeat (5) @(posedge CP_tb);
        
        $display("Time %t: Test Complete.", $time);
        $stop;
    end

endmodule