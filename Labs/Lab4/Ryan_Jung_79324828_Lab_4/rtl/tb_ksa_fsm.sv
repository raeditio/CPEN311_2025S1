`timescale 1ns/1ps

module tb_ksa_fsm;

    // Inputs to DUT
    logic CLOCK_50;
    logic reset;
    logic [7:0] s_q;
    logic [7:0] e_q;

    // Outputs from DUT
    logic [7:0] s_address;
    logic [4:0] e_address;
    logic [4:0] d_address;
    logic [7:0] s_data;
    logic [7:0] d_data;
    logic [23:0] secretkey;
    logic s_wren;
    logic d_wren;
    logic led0, led1;

    // Instantiate DUT
    ksa_fsm dut (
        .CLOCK_50(CLOCK_50),
        .reset(reset),
        .s_q(s_q),
        .e_q(e_q),
        .s_address(s_address),
        .e_address(e_address),
        .d_address(d_address),
        .s_data(s_data),
        .d_data(d_data),
        .secretkey(secretkey),
        .s_wren(s_wren),
        .d_wren(d_wren),
        .led0(led0),
        .led1(led1)
    );

    // Simulated memory
    logic [7:0] s_mem [0:255];
    logic [7:0] e_mem [0:31];

    // Clock generator: 50MHz
    always #10 CLOCK_50 = ~CLOCK_50;

    // Combinational reads
    always @(*) begin
        s_q = s_mem[s_address];
        e_q = e_mem[e_address];
    end

    // Synchronous writes
    always @(posedge CLOCK_50) begin
        if (s_wren)
            s_mem[s_address] <= s_data;
        if (d_wren)
            $display("Decrypted: d[%0d] = 0x%0h (%s)", d_address, d_data, (d_data >= 32 && d_data < 127) ? {d_data} : "?");
    end

    // Initialization block
    initial begin
        integer i;

        // Initialize clock and inputs
        CLOCK_50 = 0;
        reset = 1;

        // Initialize memory contents
        for (i = 0; i < 256; i = i + 1)
            s_mem[i] = 0;

        for (i = 0; i < 32; i = i + 1)
            e_mem[i] = 8'h20; // space (ASCII 32)

        // Example encrypted input (dummy values)
        e_mem[0] = 8'h91;
        e_mem[1] = 8'h82;
        e_mem[2] = 8'h77;
        e_mem[3] = 8'h45;
        e_mem[4] = 8'h23;

        // Release reset after a short delay
        #50;
        reset = 0;

        // Run simulation
        #200000;
        $display("Simulation complete.");
        $stop;
    end

endmodule
