module modulation_unit (
    input  logic signed [11:0] sin,
    input  logic signed [11:0] cos,
    input  logic [2:0] modulation_selector, // [2]=QPSK enable, [1:0]=type
    input  logic [1:0] lfsr,

    output logic signed [11:0] modulation_out
);

    always_comb begin
        if (modulation_selector[2]) begin
            // QPSK logic: 4 quadrants based on lfsr
            if (lfsr[0]) begin
                modulation_out = lfsr[1] ? sin : -sin;
            end else begin
                modulation_out = lfsr[1] ? cos : -cos;
            end
        end else begin
            case (modulation_selector[1:0])
                2'b00: modulation_out = lfsr[0] ? sin : 12'sd0;     // ASK
                2'b01: modulation_out = sin;                        // Unmodulated
                2'b10: modulation_out = lfsr[0] ? -sin : sin;       // BPSK
                2'b11: modulation_out = lfsr[0] ? 12'sd0 : 12'sd2048;// Optional/FSK style
                default: modulation_out = 12'sd0;
            endcase
        end
    end

endmodule