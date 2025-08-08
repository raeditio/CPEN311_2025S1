`timescale 1ns/1ps

module tb_lfsr;

    logic clk = 0, reset = 0;
    logic [4:0] lfsr_out;

    lfsr_5bit dut (
        .clk(clk),
        .reset(reset),
        .lfsr_out(lfsr_out)
    );

    always #10 clk = ~clk; // 50 MHz

    initial begin
        $display("Starting LFSR simulation");
        $dumpfile("lfsr.vcd");
        $dumpvars(0, tb_lfsr);

        reset = 1;
        #25 reset = 0;

        repeat (20) @(posedge clk);
        $finish;
    end

endmodule
