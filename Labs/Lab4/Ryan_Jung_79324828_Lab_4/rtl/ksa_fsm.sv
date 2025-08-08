module ksa_fsm( 
    input wire CLOCK_50,
    input wire reset,
    input wire [7:0] s_q,
    input wire [7:0] e_q,
    output reg [7:0] s_address,
    output reg [4:0] e_address,
    output reg [4:0] d_address,
    output reg [7:0] s_data,
    output reg [7:0] d_data,
    output reg [23:0] secretkey,
    output reg s_wren,
    output reg d_wren,
    output reg led0,
    output reg led1
);

    reg [7:0] i, j, element_i, element_j, address_f, f, element_e, data_check;
    reg [4:0] k;
    reg [1:0] key_element;
    reg [7:0] key;

    typedef enum {
        S_INIT_SBOX_WRITE        = 1,
        S_INIT_WRITE_FINISH      = 2,
        S_KSA_INIT               = 3,
        S_KSA_SET_KEY_IDX        = 4,
        S_KSA_FETCH_KEY_BYTE     = 5,
        S_KSA_COMPUTE_J          = 6,
        S_KSA_READ_S_I           = 7,
        S_KSA_READ_S_I_WAIT      = 8,
        S_KSA_READ_S_J           = 9,
        S_KSA_READ_S_J_WAIT      = 10,
        S_KSA_STORE_S_J          = 11,
        S_KSA_WRITE_S_J_AT_I     = 12,
        S_KSA_WRITE_S_I_AT_J     = 13,
        S_KSA_SWAP_DONE          = 14,
        S_KSA_LOOP_NEXT          = 15,
        S_PRGA_INIT              = 16,
        S_PRGA_INC_I             = 17,
        S_PRGA_READ_S_I          = 18,
        S_PRGA_READ_S_I_WAIT     = 19,
        S_PRGA_UPDATE_J          = 20,
        S_PRGA_READ_S_J          = 21,
        S_PRGA_READ_S_J_WAIT     = 22,
        S_PRGA_STORE_S_J         = 23,
        S_PRGA_WRITE_S_J_AT_I    = 24,
        S_PRGA_WRITE_S_I_AT_J    = 25,
        S_PRGA_SWAP_DONE         = 26,
        S_PRGA_COMPUTE_ADDR_F    = 27,
        S_PRGA_READ_S_F          = 28,
        S_PRGA_READ_S_F_WAIT     = 29,
        S_PRGA_READ_CIPHER_INPUT = 30,
        S_PRGA_WAIT_CIPHER_INPUT = 31,
        S_PRGA_STORE_CIPHER_BYTE = 32,
        S_DECRYPT_VALIDATE_CHAR  = 33,
        S_BRUTE_FORCE_NEXT_KEY   = 34,
        S_DECRYPT_FAIL           = 35,
        S_RESET_FOR_NEXT_KEY     = 36,
        S_WRITE_DECRYPT_OUTPUT   = 37,
        S_LOOP_CHECK_OUTPUT_DONE = 38,
        S_DONE                   = 39
    } state_type;

    state_type state;

    always_ff @(posedge CLOCK_50 or posedge reset) begin
        if (reset) begin
            i <= 8'b0;
            k <= 0;
            s_address <= 8'b0;
            s_wren <= 1'b0;
            s_data <= 8'b0;
            d_wren <= 0;
            d_data <= 0;
            d_address <= 0;
            secretkey <= 0;
            led0 <= 0;
            led1 <= 1;
            state <= S_INIT_SBOX_WRITE;
        end else begin
            case(state)
                S_INIT_SBOX_WRITE: begin
                    s_address <= i;
                    s_data <= i;
                    s_wren <= 1;
                    i <= i + 1;
                    if (i == 255) begin
                        s_address <= i;
                        s_data <= i;
                        state <= S_KSA_INIT;
                    end
                end
                S_KSA_INIT: begin
                    i <= 0;
                    j <= 0;
                    s_wren <= 0;
                    state <= S_KSA_SET_KEY_IDX;
                end
                S_KSA_SET_KEY_IDX: begin
                    s_address <= i;
                    key_element <= i % 3;
                    state <= S_KSA_FETCH_KEY_BYTE;
                end
                S_KSA_FETCH_KEY_BYTE: begin
                    case (key_element)
                        2'b00: key <= secretkey[23:16];
                        2'b01: key <= secretkey[15:8];
                        2'b10: key <= secretkey[7:0];
                    endcase
                    state <= S_KSA_COMPUTE_J;
                end
                S_KSA_COMPUTE_J: begin
                    j <= (j + s_q + key);
                    state <= S_KSA_READ_S_I;
                end
                S_KSA_READ_S_I: begin
                    s_address <= i;
                    s_wren <= 0;
                    state <= S_KSA_READ_S_I_WAIT;
                end
                S_KSA_READ_S_I_WAIT: begin
                    state <= S_KSA_READ_S_J;
                end
                S_KSA_READ_S_J: begin
                    element_i <= s_q;
                    s_address <= j;
                    state <= S_KSA_READ_S_J_WAIT;
                end
                S_KSA_READ_S_J_WAIT: begin
                    state <= S_KSA_STORE_S_J;
                end
                S_KSA_STORE_S_J: begin
                    element_j <= s_q;
                    state <= S_KSA_WRITE_S_J_AT_I;
                end
                S_KSA_WRITE_S_J_AT_I: begin
                    s_address <= j;
                    s_data <= element_i;
                    s_wren <= 1;
                    state <= S_KSA_WRITE_S_I_AT_J;
                end
                S_KSA_WRITE_S_I_AT_J: begin
                    s_address <= i;
                    s_data <= element_j;
                    s_wren <= 1;
                    state <= S_KSA_SWAP_DONE;
                end
                S_KSA_SWAP_DONE: begin
                    s_wren <= 0;
                    state <= S_KSA_LOOP_NEXT;
                end
                S_KSA_LOOP_NEXT: begin
                    i <= i + 1;
                    if (i == 255) state <= S_PRGA_INIT;
                    else state <= S_KSA_SET_KEY_IDX;
                end
                S_PRGA_INIT: begin
                    i <= 0;
                    j <= 0;
                    k <= 0;
                    s_wren <= 0;
                    d_wren <= 0;
                    state <= S_PRGA_INC_I;
                end
                S_PRGA_INC_I: begin
                    i <= i + 1;
                    state <= S_PRGA_READ_S_I;
                end
                S_PRGA_READ_S_I: begin
                    s_address <= i;
                    s_wren <= 0;
                    state <= S_PRGA_READ_S_I_WAIT;
                end
                S_PRGA_READ_S_I_WAIT: begin
                    state <= S_PRGA_UPDATE_J;
                end
                S_PRGA_UPDATE_J: begin
                    j <= (j + s_q);
                    element_i <= s_q;
                    state <= S_PRGA_READ_S_J;
                end
                S_PRGA_READ_S_J: begin
                    s_address <= j;
                    s_wren <= 0;
                    state <= S_PRGA_READ_S_J_WAIT;
                end
                S_PRGA_READ_S_J_WAIT: begin
                    state <= S_PRGA_STORE_S_J;
                end
                S_PRGA_STORE_S_J: begin
                    element_j <= s_q;
                    state <= S_PRGA_WRITE_S_J_AT_I;
                end
                S_PRGA_WRITE_S_J_AT_I: begin
                    s_address <= j;
                    s_data <= element_i;
                    s_wren <= 1;
                    state <= S_PRGA_WRITE_S_I_AT_J;
                end
                S_PRGA_WRITE_S_I_AT_J: begin
                    s_address <= i;
                    s_data <= element_j;
                    s_wren <= 1;
                    state <= S_PRGA_SWAP_DONE;
                end
                S_PRGA_SWAP_DONE: begin
                    s_wren <= 0;
                    state <= S_PRGA_COMPUTE_ADDR_F;
                end
                S_PRGA_COMPUTE_ADDR_F: begin
                    address_f <= element_i + element_j;
                    state <= S_PRGA_READ_S_F;
                end
                S_PRGA_READ_S_F: begin
                    s_address <= address_f;
                    s_wren <= 0;
                    state <= S_PRGA_READ_S_F_WAIT;
                end
                S_PRGA_READ_S_F_WAIT: begin
                    state <= S_PRGA_READ_CIPHER_INPUT;
                end
                S_PRGA_READ_CIPHER_INPUT: begin
                    f <= s_q;
                    e_address <= k;
                    state <= S_PRGA_WAIT_CIPHER_INPUT;
                end
                S_PRGA_WAIT_CIPHER_INPUT: begin
                    state <= S_PRGA_STORE_CIPHER_BYTE;
                end
                S_PRGA_STORE_CIPHER_BYTE: begin
                    element_e <= e_q;
                    state <= S_DECRYPT_VALIDATE_CHAR;
                end
                S_DECRYPT_VALIDATE_CHAR: begin
                    data_check = (element_e ^ f);
                    if (data_check == 8'd32 || (data_check >= 8'd97 && data_check <= 8'd122))
                        state <= S_WRITE_DECRYPT_OUTPUT;
                    else
                        state <= S_BRUTE_FORCE_NEXT_KEY;
                end
                S_BRUTE_FORCE_NEXT_KEY: begin
                    if (secretkey == 24'hFFFFFF)
                        state <= S_DECRYPT_FAIL;
                    else begin
                        secretkey <= secretkey + 1;
                        state <= S_RESET_FOR_NEXT_KEY;
                    end
                end
                S_RESET_FOR_NEXT_KEY: begin
                    i <= 0;
                    state <= S_INIT_SBOX_WRITE;
                end
                S_WRITE_DECRYPT_OUTPUT: begin
                    d_data <= (element_e ^ f);
                    d_address <= k;
                    d_wren <= 1;
                    state <= S_LOOP_CHECK_OUTPUT_DONE;
                end
                S_LOOP_CHECK_OUTPUT_DONE: begin
                    k <= k + 1;
                    d_wren <= 0;
                    if (k == 31) state <= S_DONE;
                    else state <= S_PRGA_INC_I;
                end
                S_DONE: begin
                    s_wren <= 0;
                    d_wren <= 0;
                    led0 <= 1;
                    led1 <= 1;
                    state <= S_DONE;
                end
                S_DECRYPT_FAIL: begin
                    s_wren <= 0;
                    d_wren <= 0;
                    led0 <= 1;
                    led1 <= 1;
                    state <= S_DECRYPT_FAIL;
                end
                default: state <= S_INIT_SBOX_WRITE;
            endcase
        end
    end
endmodule