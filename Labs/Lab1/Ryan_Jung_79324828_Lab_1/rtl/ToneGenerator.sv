module ToneGenerator (
    input logic clk,
    input logic [2:0] tone_sel,
    output logic squarewave = 0
);
    logic [15:0] divider;
    logic [15:0] counter = 0;

    ClockDivider freq_selector (
        .tone_sel(tone_sel),
        .divider(divider)
    );

    always_ff @(posedge clk)
        if (counter >= divider) begin
            counter <= 0;
            squarewave <= ~squarewave;
        end else
            counter <= counter + 1;
endmodule