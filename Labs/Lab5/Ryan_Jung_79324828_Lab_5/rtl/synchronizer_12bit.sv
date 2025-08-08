module synchronizer_12bit (
    input  logic              fast_clk,   // Source domain clock (e.g., CLOCK_50)
    input  logic              slow_clk,   // Destination domain clock (e.g., sampler)
    input  logic signed [11:0] data_in,   // From fast_clk domain
    output logic signed [11:0] data_out   // Synchronized to slow_clk domain
);

    // Register for metastability protection
    logic signed [11:0] sync_reg1, sync_reg2;

    // Sample the input in the fast clock domain
    logic signed [11:0] staged_data;
    always_ff @(posedge fast_clk) begin
        staged_data <= data_in;
    end

    // Double-register into the slow clock domain (synchronization)
    always_ff @(posedge slow_clk) begin
        sync_reg1 <= staged_data;
        sync_reg2 <= sync_reg1;
    end

    assign data_out = sync_reg2;

endmodule
