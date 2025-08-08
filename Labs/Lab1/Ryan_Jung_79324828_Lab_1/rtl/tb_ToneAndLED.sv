
`timescale 1ns/1ps

module tb_ToneAndLED;
    logic clk;
    logic [2:0] tone_sel;
    wire squarewave;
    logic [7:0] LED;

    // DUTs
    ToneGenerator tone_inst (
        .clk(clk),
        .tone_sel(tone_sel),
        .squarewave(squarewave)
    );

    logic [25:0] counter_1hz = 0;
    logic clk_1hz = 0;
    logic [2:0] led_pos = 0;
    logic direction = 1;

    assign LED = 8'b00000001 << led_pos;

    // LED logic
    always_ff @(posedge clk_1hz) begin
        if (direction) begin
            if (led_pos == 7) begin
                direction <= 0;
                led_pos <= led_pos - 1;
            end else begin
                led_pos <= led_pos + 1;
            end
        end else begin
            if (led_pos == 0) begin
                direction <= 1;
                led_pos <= led_pos + 1;
            end else begin
                led_pos <= led_pos - 1;
            end
        end
    end

    // Clock divider for 1Hz simulation (reduced divider for faster simulation)
    always_ff @(posedge clk) begin
        if (counter_1hz >= 50000) begin  // simulate 1Hz faster
            counter_1hz <= 0;
            clk_1hz <= ~clk_1hz;
        end else begin
            counter_1hz <= counter_1hz + 1;
        end
    end

    // 50 MHz clock generator (20ns period)
    always #10 clk = ~clk;

    initial begin
        clk = 0;
        tone_sel = 3'b000;

        $display("Starting ToneGenerator + LED simulation...");
        $dumpfile("tone_led.vcd");
        $dumpvars(0, tb_ToneAndLED);

        // Change tones
        #100000 tone_sel = 3'b001;
        #100000 tone_sel = 3'b010;
        #100000 tone_sel = 3'b011;

        #1000000;  // let LED sweep run

        $finish;
    end
endmodule
