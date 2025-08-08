`timescale 1ns/1ps

module tb_synchronizer_12bit;

    // Inputs
    logic fast_clk;
    logic slow_clk;
    logic signed [11:0] data_in;

    // Output
    logic signed [11:0] data_out;

    // Instantiate the synchronizer
    synchronizer_12bit dut (
        .fast_clk(fast_clk),
        .slow_clk(slow_clk),
        .data_in(data_in),
        .data_out(data_out)
    );

    // Generate fast clock (e.g., 50 MHz)
    always #10 fast_clk = ~fast_clk;

    // Generate slow clock (e.g., 10 MHz)
    always #50 slow_clk = ~slow_clk;

    initial begin
        // Initialize
        fast_clk = 0;
        slow_clk = 0;
        data_in = 0;

        $display("Time\tfast_clk\tslow_clk\tdata_in\tdata_out");
        $monitor("%0t\t%b\t\t%b\t\t%0d\t%0d", $time, fast_clk, slow_clk, data_in, data_out);

        // Wait a few cycles
        #100;

        // Change input data a few times
        repeat (6) begin
            @(posedge fast_clk);
            data_in = $random % 2048; // simulate signed values in range
        end

        // Hold steady for sync
        repeat (10) @(posedge slow_clk);

        $display("Simulation complete.");
        $finish;
    end

endmodule
