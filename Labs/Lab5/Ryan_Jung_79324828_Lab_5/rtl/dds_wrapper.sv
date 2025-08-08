module dds_wrapper (
    input logic clk_50,         // 50 MHz system clock
    input logic reset_n,        // Active-low reset
    output logic signed [11:0] dds_out
);

    logic [31:0] phase_inc;

    // Precomputed tuning word for 3 Hz
    // Tuning word = (3 * 2^32 / 50e6) + 0.5 ≈ 257698
    assign phase_inc = 32'd257698;

    waveform_gen dds_inst (
        .clk(clk_50),
        .reset(~reset_n),       // DDS expects active-low reset
        .en(1'b1),              // Always enabled
        .phase_inc(phase_inc),
        .sin_out(dds_out),      // You may also access cos/squ/saw if needed
        .cos_out(),
        .squ_out(),
        .saw_out()
    );

endmodule