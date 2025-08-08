module signal_unit (
    input  logic [2:0] signal_selector,     // [2] = raw signal mode
    input  logic signed [11:0] sin,
    input  logic signed [11:0] cos,
    input  logic signed [11:0] saw,
    input  logic signed [11:0] squ,
    output logic signed [11:0] signal_out
);

    always_comb begin
        if (signal_selector[2]) begin
            // Raw signal mode: choose sin/cos/saw/squ
            case (signal_selector[1:0])
                2'b00: signal_out = sin;
                2'b01: signal_out = cos;
                2'b10: signal_out = saw;
                2'b11: signal_out = squ;
                default: signal_out = sin;
            endcase
        end else begin
            // Default: output sine wave
            signal_out = sin;
        end
    end

endmodule
