module ClockDivider (
    input [2:0] tone_sel, // SW[3:1]
    output logic [15:0] divider
);
    always_comb
        case (tone_sel)
            3'd0: divider = 47801;   // 50_000_000 / (2 * 523)     Do
            3'd1: divider = 42589;   // 50_000_000 / (2 * 587)     Re
            3'd2: divider = 37936;   // 50_000_000 / (2 * 659)     Mi
            3'd3: divider = 35817;   // 50_000_000 / (2 * 698)     Fa
            3'd4: divider = 31928;   // 50_000_000 / (2 * 783)     Sol
            3'd5: divider = 28409;   // 50_000_000 / (2 * 880)     La
            3'd6: divider = 25329;   // 50_000_000 / (2 * 987)     Si
            3'd7: divider = 23901;   // 50_000_000 / (2 * 1046)    Do (high)
            default: divider = 47801;
        endcase
endmodule