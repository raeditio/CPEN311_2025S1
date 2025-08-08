module FlashAddressCounter (
    input  logic        clk,
    input  logic        reset_addr,
    input  logic        new_sample,
    input  logic        direction,
    input  logic        playing,
    output logic [21:0] sample_index
);

    always_ff @(posedge clk) begin
        if (reset_addr) begin
            sample_index <= direction ? 22'h1FFFFF : 22'd0;
        end else if (new_sample && playing) begin
            sample_index <= direction ? sample_index - 1 : sample_index + 1;
        end
    end

endmodule