`default_nettype none
`define USE_PACOBLAZE

module picoblaze_template #(
    parameter clk_freq_in_hz = 25000000
)(
    output reg [7:0] led,
    output reg led_heartbeat,         // LEDR[0] 1Hz heartbeat
    input clk,
    input [7:0] input_data,
    output wire [23:0] sseg,
    input wire interrupt,              // External interrupt input
    output wire interrupt_ack          // PicoBlaze interrupt acknowledge
);

// ------------------------------------------------------------------------------------
// KCPSM3 signals
// ------------------------------------------------------------------------------------

wire [9:0] address;
wire [17:0] instruction;
wire [7:0] port_id;
wire [7:0] out_port;
reg [7:0] in_port;
wire write_strobe;
wire read_strobe;
wire kcpsm3_reset = 1'b0;              // No reset control needed here

// ------------------------------------------------------------------------------------
// PicoBlaze instantiation
// ------------------------------------------------------------------------------------

pacoblaze3 led_8seg_kcpsm (
    .address(address),
    .instruction(instruction),
    .port_id(port_id),
    .write_strobe(write_strobe),
    .out_port(out_port),
    .read_strobe(read_strobe),
    .in_port(in_port),
    .interrupt(interrupt),
    .interrupt_ack(interrupt_ack),
    .reset(kcpsm3_reset),
    .clk(clk)
);

// ------------------------------------------------------------------------------------
// Program ROM (from .mem file)
// ------------------------------------------------------------------------------------

wire [19:0] raw_instruction;

pacoblaze_instruction_memory pacoblaze_instruction_memory_inst (
    .addr(address),
    .outdata(raw_instruction)
);

always @ (posedge clk) begin
    instruction <= raw_instruction[17:0];
end

// ------------------------------------------------------------------------------------
// PicoBlaze Input Ports
// ------------------------------------------------------------------------------------

always @ (posedge clk) begin
    case (port_id[7:0])
        8'h00: in_port <= input_data;
        default: in_port <= 8'bx;
    endcase
end

// ------------------------------------------------------------------------------------
// PicoBlaze Output Ports
// ------------------------------------------------------------------------------------

always @ (posedge clk) begin
    // Port 80h: LED volume bar (mapped to led[7:0])
    if (write_strobe && port_id == 8'h80)
        led <= out_port;

    // Port 08h: Heartbeat output to LEDR[0]
    if (write_strobe && port_id == 8'h08)
        led_heartbeat <= out_port[0]; // Only LSB

    // Optional: 7-segment or debugging outputs
    if (write_strobe && port_id == 8'h40)
        sseg[7:0] <= out_port;

    if (write_strobe && port_id == 8'h20)
        sseg[15:8] <= out_port;

    if (write_strobe && port_id == 8'h10)
        sseg[23:16] <= out_port;
end

endmodule