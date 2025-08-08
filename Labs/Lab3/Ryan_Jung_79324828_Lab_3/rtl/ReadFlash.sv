module ReadFlash (
    input  logic        clk,
    input  logic        TD_CLK27,
    input  logic        flash_mem_waitrequest,
    input  logic        flash_mem_readdata_valid,
    input  logic [31:0] flash_mem_readdata,
    input  logic        playing,
    input  logic        direction,
    input  logic        reset_addr,
    input  logic        speed_up_event,
    input  logic        speed_down_event,
    input  logic        speed_reset_event,
    output logic        new_sample,
    output logic        flash_mem_read,
    output logic [19:0] flash_mem_address,
    output logic [15:0] flash_data
);

    // 44kHz sample clock
    logic [15:0] frequency_divider = 16'd613;

    // Sample address index
    wire  [19:0] sample_index;

    // FSM state encoding
    typedef enum logic [1:0] {
        IDLE,
        READ,
        WAIT_VALID
    } fsm_state_t;

    fsm_state_t state;

    // Flash memory interface
    always_ff @(posedge clk) begin
        case (state)
            IDLE: begin
                if (new_sample && playing) begin
                    flash_mem_address <= sample_index >> 1; // Convert byte index to word address
                    flash_mem_read    <= 1'b1;
                    state             <= READ;
                end
            end
            READ: begin
                if (reset_addr) state <= IDLE;
                else if (!flash_mem_waitrequest) begin
                    flash_mem_read <= 1'b0;
                    state          <= WAIT_VALID;
                end
            end
            WAIT_VALID: begin
                if (reset_addr) state <= IDLE;
                else if (flash_mem_readdata_valid) begin
                    flash_data <= sample_index[0] ? 
                                    flash_mem_readdata[31:16] : 
                                    flash_mem_readdata[15:0];
                    state <= IDLE;
                end
            end
            default: state <= IDLE;
        endcase
    end

    // Frequency Divider Control
    always_ff @(posedge clk) begin
        if (speed_reset_event)
            frequency_divider <= 16'd613;  // 27MHz / (2 * 22050) = 613
        else if (speed_up_event && frequency_divider > 16'd10)
            frequency_divider <= frequency_divider - 16'd10;
        else if (speed_down_event)
            frequency_divider <= frequency_divider + 16'd10;
    end

    // Flash address counter instance
    FlashAddressCounter addr_inst (
        .clk(clk),
        .reset_addr(reset_addr),
        .new_sample(new_sample),
        .direction(direction),
        .playing(playing),
        .sample_index(sample_index)
    );

    // Sample clock generator (44kHz)
    FlashReadStimulus stim_inst (
        .clk_50(clk),
        .TD_CLK27(TD_CLK27),
        .frequency_divider(frequency_divider),
        .new_sample(new_sample)
    );

endmodule