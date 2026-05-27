`timescale 1ns / 1ps

module counter_chain_tb;

    // --- Testbench Signals ---
    reg CLK_IN_tb;
    reg RESET_N_tb;
    
    wire LAST_TC_tb;
    wire [15:0] LED_OUT_tb;

    // --- Instantiate the Counter Chain ---
    // We must override the parameter to match the file we're testing.
    counter_chain #(
        .NUM_COUNTERS(10)
    ) UUT (
        .CLK_IN(CLK_IN_tb),
        .RESET_N(RESET_N_tb),
        .LAST_TC(LAST_TC_tb),
        .LED_OUT(LED_OUT_tb)
    );

    // --- Clock Generator ---
    // Create a 10ns clock (100 MHz)
    initial begin
        CLK_IN_tb = 0;
        forever #5 CLK_IN_tb = ~CLK_IN_tb;
    end

    // --- Test Sequence ---
    initial begin
        $display("Time %t: Starting Testbench...", $time);
        
        // 1. Assert Reset
        RESET_N_tb = 1'b0; // Active-low reset
        
        repeat (5) @(posedge CLK_IN_tb);
        
        // 2. Release Reset
        $display("Time %t: Releasing Reset. Counter 0 will start.", $time);
        RESET_N_tb = 1'b1;

        // 3. Wait for Counter 0 to reach 16'hFFFE
        // This will take 65,535 clock cycles
        repeat (65535) @(posedge CLK_IN_tb);

        $display("Time %t: Counter 0 is at 16'hFFFE.", $time);
        $display("LED_OUT (Q[0]) = %h", LED_OUT_tb);

        // 4. Next Clock Edge: Counter 0 rolls over to FFFF
        @(posedge CLK_IN_tb);
        $display("Time %t: Counter 0 is at 16'hFFFF. TC[0] is now HIGH.", $time);
        
        // We use hierarchical names to look "inside" the UUT
        $display("LED_OUT (Q[0]) = %h, Q[1] = %h, TC[0] = %b",
                 LED_OUT_tb, UUT.q_out[1], UUT.tc_wire[0]);

        // 5. Next Clock Edge: Chain is tested
        // - Counter 0 rolls over to 0000.
        // - TC[0] goes LOW.
        // - Counter 1 (which was enabled for one cycle) increments to 1.
        @(posedge CLK_IN_tb);
        $display("Time %t: Counter 0 rolled over. Counter 1 should be 1.", $time);
        $display("LED_OUT (Q[0]) = %h, Q[1] = %h, TC[0] = %b",
                 LED_OUT_tb, UUT.q_out[1], UUT.tc_wire[0]);
                 
        if (UUT.q_out[1] == 16'h0001) begin
            $display("SUCCESS: Chain logic is working!");
        end else begin
            $display("FAILURE: Chain logic is NOT working.");
        end

        $stop;
    end

endmodule
