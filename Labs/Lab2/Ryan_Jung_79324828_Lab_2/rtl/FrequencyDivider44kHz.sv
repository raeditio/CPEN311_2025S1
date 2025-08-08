module FrequencyDivider44kHz (
    input logic clk,
    input logic [15:0] frequency_divider,
    output logic clk_out
);

    logic [15:0] counter;

    always_ff @(posedge clk) begin
        if (counter == 0) begin
            counter <= frequency_divider;
            clk_out <= ~clk_out;
        end else begin
            counter <= counter - 1;
        end
    end
endmodule
