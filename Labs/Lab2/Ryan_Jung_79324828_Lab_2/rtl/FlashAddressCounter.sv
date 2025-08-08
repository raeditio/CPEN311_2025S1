module FlashAddressCounter (
    input  logic        clk,
    input  logic        reset_addr,
    input  logic        new_sample,
    input  logic        direction,
    input  logic        playing,
    output logic [19:0] sample_index
);

    always_ff @(posedge clk) begin
        if (reset_addr) begin
            sample_index <= 20'd0;
        end else if (new_sample && playing) begin
            if (direction)
                sample_index <= sample_index - 1;
            else
                sample_index <= sample_index + 1;
        end
    end

endmodule