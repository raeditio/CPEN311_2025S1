`timescale 1ns/1ps

module tb_modulation;

    logic [11:0] sin, cos;
    logic [1:0] lfsr;
    logic [2:0] modulation_selector;
    logic signed [11:0] modulation_out;

    modulation_unit dut (
        .sin(sin),
        .cos(cos),
        .modulation_selector(modulation_selector),
        .lfsr(lfsr),
        .modulation_out(modulation_out)
    );

    initial begin
        sin = 12'sd1000;
        cos = 12'sd500;

        $dumpfile("modulation.vcd");
        $dumpvars(0, tb_modulation);

        foreach (modulation_selector[i]) begin
            foreach (lfsr[j]) begin
                modulation_selector = i;
                lfsr = j;
                #20;
            end
        end
        $finish;
    end

endmodule
