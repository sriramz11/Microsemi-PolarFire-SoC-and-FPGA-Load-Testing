// File: counter_chain.v
// This is your TOP-LEVEL module, now updated.

module counter_chain (
    input CLK_IN,       // Main clock input from the FPGA board
    input RESET_N,      // Active-low reset button from the board
    output LAST_TC,     // The TC from the very last counter
    output [15:0] LED_OUT // Connect to LEDs for verification
);

    parameter NUM_COUNTERS = 2300;

    // --- Internal Wires ---
    wire [NUM_COUNTERS-1:0] tc_wire;
    wire [NUM_COUNTERS-1:0] en_wire;
    wire [15:0] q_out [NUM_COUNTERS-1:0];

    // --- Chaining Logic ---
    assign en_wire[0] = 1'b1;

    genvar i;
    generate
      /* synthesis loop_limit 4000 */
        for (i = 0; i < NUM_COUNTERS - 1; i = i + 1) begin : chain_logic
            assign en_wire[i+1] = tc_wire[i];
        end
    endgenerate

    assign LAST_TC = tc_wire[NUM_COUNTERS-1];

    // --- Generate Counters ---

    generate
      /* synthesis loop_limit 4000 */
        for (i = 0; i < NUM_COUNTERS; i = i + 1) begin : counter_gen_block
            
            // We now instantiate "counter_simple" and connect
            // its 3 inputs (CP, SR, EN)
            counter_simple U_Counter_Inst (
                .CP(CLK_IN),
                .SR(~RESET_N),      // Board reset is active-low
                .EN(en_wire[i]),    // Connect to our generated enable wire
                .Q(q_out[i]),       // Connect to Q wire array
                .TC(tc_wire[i])     // Connect to TC wire array
            );
        end
    endgenerate
    
    // --- Verification Output ---
    assign LED_OUT = q_out[0];

endmodule