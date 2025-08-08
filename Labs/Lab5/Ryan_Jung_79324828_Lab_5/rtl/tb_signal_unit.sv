`timescale 1ns/1ps

module tb_signal_unit;

    logic [2:0] signal_selector;
    logic signed [11:0] sin, cos, saw, squ;
    logic signed [11:0] signal_out;

    signal_unit dut (
        .signal_selector(signal_selector),
        .sin(sin),
        .cos(cos),
        .saw(saw),
        .squ(squ),
        .signal_out(signal_out)
    );

    initial begin
        sin = 12'sd1000;
        cos = 12'sd500;
        saw = 12'sd200;
        squ = 12'sd1500;

        $dumpfile("signal.vcd");
        $dumpvars(0, tb_signal_unit);

        for (int i = 0; i < 8; i++) begin
            signal_selector = i;
            #10;
        end

        $finish;
    end

endmodule
