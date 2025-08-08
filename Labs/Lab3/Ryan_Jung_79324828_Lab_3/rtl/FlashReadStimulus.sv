module FlashReadStimulus (
    input  logic        clk_50,
    input  logic        TD_CLK27,
    input  logic [15:0] frequency_divider,
    output logic        new_sample
);

    logic clk_44kHz;
    logic sync_ff1, sync_ff2;

    // 44 kHz frequency divider from 27 MHz
    FrequencyDivider44kHz divider_inst (
        .clk(TD_CLK27),
        .frequency_divider(frequency_divider),
        .clk_out(clk_44kHz)
    );

    // Clock domain crossing: 44kHz clock into 50MHz domain
    always_ff @(posedge clk_50) begin
        sync_ff1 <= clk_44kHz;
        sync_ff2 <= sync_ff1;
    end

    assign new_sample = (sync_ff1 && !sync_ff2);  // rising edge detector

endmodule
