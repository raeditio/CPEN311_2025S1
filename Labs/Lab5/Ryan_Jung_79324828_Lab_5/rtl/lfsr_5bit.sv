module lfsr_5bit (
    input logic clk,
    input logic reset,
    output logic [4:0] lfsr_out
);
    logic [4:0] state;

    always_ff @(posedge clk or posedge reset) begin
        if (reset) begin
            state <= 5'b00001;  // must not be 0
        end else begin
            // PN5 taps: feedback = bit 5 XOR bit 3 (bits 4 and 2)
            state <= {state[3:0], state[4] ^ state[2]};
        end
    end

    assign lfsr_out = state;
endmodule