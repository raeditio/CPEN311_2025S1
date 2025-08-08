
`timescale 1ns / 1ps
module tb_ReadFlash;

    // Inputs
    logic clk = 0;
    logic TD_CLK27 = 0;
    logic flash_mem_waitrequest = 0;
    logic flash_mem_readdata_valid = 0;
    logic [31:0] flash_mem_readdata = 32'h1234_5678;
    logic playing = 0;
    logic direction = 0;
    logic reset_addr = 0;
    logic speed_up_event = 0;
    logic speed_down_event = 0;
    logic speed_reset_event = 1;

    // Outputs
    logic flash_mem_read;
    logic [19:0] flash_mem_address;
    logic [15:0] flash_data;

    // Instantiate the Unit Under Test (UUT)
    ReadFlash uut (
        .clk(clk),
        .TD_CLK27(TD_CLK27),
        .flash_mem_waitrequest(flash_mem_waitrequest),
        .flash_mem_readdata_valid(flash_mem_readdata_valid),
        .flash_mem_readdata(flash_mem_readdata),
        .playing(playing),
        .direction(direction),
        .reset_addr(reset_addr),
        .speed_up_event(speed_up_event),
        .speed_down_event(speed_down_event),
        .speed_reset_event(speed_reset_event),
        .flash_mem_read(flash_mem_read),
        .flash_mem_address(flash_mem_address),
        .flash_data(flash_data)
    );

    // Generate clocks
    always #10 clk = ~clk;       // 50MHz
    always #18.5 TD_CLK27 = ~TD_CLK27;  // 27MHz

    // Stimulus
    initial begin
        $dumpfile("ReadFlash_tb.vcd");
        $dumpvars(0, tb_ReadFlash);

        #50;
        speed_reset_event = 0;

	#50;
	playing = 1;

        #50;
        // Trigger speed changes
        speed_up_event = 1; #20 speed_up_event = 0;
        #50;
        speed_down_event = 1; #20 speed_down_event = 0;

        // Simulate a flash read cycle
        forever begin
            @(posedge clk);
            if (flash_mem_read) begin
                flash_mem_readdata_valid <= 1;
                flash_mem_readdata <= $random;
            end else begin
                flash_mem_readdata_valid <= 0;
            end
        end
    end

endmodule
