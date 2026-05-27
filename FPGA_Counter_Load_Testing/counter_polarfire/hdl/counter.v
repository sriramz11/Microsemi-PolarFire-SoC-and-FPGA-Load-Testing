// File: counter_simple.v
// This is your new, lightweight 16-bit counter.

module counter_simple (
    input CP,               // Clock
    input SR,               // Active low synchronous reset
    input EN,               // Count Enable
    output reg [15:0] Q,  // Counter output register
    output TC              // Terminal count
);

    // Sequential logic: rising-edge triggered
    // Priority: Reset > Count > Hold
    always @(posedge CP) begin
        if (SR == 1'b0) begin
            Q <= 16'h0000;  // Active-low synchronous reset to zero
        end
        else if (EN == 1'b1) begin
            Q <= Q + 1'b1;  // Count up
        end
        // else: No change, hold current Q value (implicit)
    end

    // Combinational logic for Terminal Count (TC)
    // TC is high ONLY when the counter is at max (ffff) AND enabled to count.
    // This is critical for the chain to work correctly.
    assign TC = (Q == 16'hffff && EN == 1'b1);

endmodule