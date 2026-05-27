`timescale 1ns / 1ps

module counter_tb;

    // --- Testbench Signals ---
    reg  CP_tb;
    reg  SR_tb;
    reg  EN_tb;
    wire [15:0] Q_tb;
    wire TC_tb;

    // --- Instantiate the Counter (Device Under Test) ---
    // Make sure this matches the module name in your counter file
    counter UUT (
        .CP(CP_tb),
        .SR(SR_tb),
        .EN(EN_tb),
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
        $display("Time %t: Starting Testbench...", $time);

        // 1. Initialize and Assert Reset
        SR_tb = 1'b0; // Active-low reset
        EN_tb = 1'b0; // Disable counting initially
        repeat (5) @(posedge CP_tb);

        // 2. Release Reset
        $display("Time %t: Releasing Reset.", $time);
        SR_tb = 1'b1;
        @(posedge CP_tb);

        // 3. Enable Counting
        $display("Time %t: Enabling Count.", $time);
        EN_tb = 1'b1;
        repeat (10) @(posedge CP_tb); // Count for 10 cycles

        // 4. Disable Counting (Hold)
        $display("Time %t: Disabling Count. Q should hold.", $time);
        EN_tb = 1'b0;
        repeat (5) @(posedge CP_tb); // Wait 5 cycles

        // 5. Re-enable Counting and count up to FFFF
        $display("Time %t: Re-enabling Count.", $time);
        EN_tb = 1'b1;

        // Wait until Q reaches FFFE
        wait (Q_tb == 16'hFFFE);
        @(posedge CP_tb); // Let Q reach FFFE

        $display("Time %t: Q reached FFFE.", $time);

        // 6. Check FFFF and TC
        @(posedge CP_tb); // Clock edge where Q should become FFFF
        $display("Time %t: Q = %h, EN = %b, TC = %b", $time, Q_tb, EN_tb, TC_tb);
        if (Q_tb == 16'hFFFF && TC_tb == 1'b1) begin
            $display("SUCCESS: Q is FFFF and TC is HIGH.");
        end else begin
            $display("FAILURE: Q or TC is incorrect at FFFF.");
        end

        // 7. Check Rollover and TC goes LOW
        @(posedge CP_tb); // Clock edge where Q should become 0000
        $display("Time %t: Q = %h, EN = %b, TC = %b", $time, Q_tb, EN_tb, TC_tb);
         if (Q_tb == 16'h0000 && TC_tb == 1'b0) begin
            $display("SUCCESS: Q rolled over to 0000 and TC is LOW.");
        end else begin
            $display("FAILURE: Q did not roll over or TC did not go low.");
        end

        $display("Time %t: Test Complete.", $time);
        $stop;
    end

endmodule
