module ksa (
	input logic CLOCK_50,
	input logic [3:0] KEY,
	input logic [9:0] SW,
	output logic [9:0] LEDR,
	output logic [6:0] HEX0,
	output logic [6:0] HEX1,
	output logic [6:0] HEX2,
	output logic [6:0] HEX3,
	output logic [6:0] HEX4,
	output logic [6:0] HEX5
);

	wire clk;
	wire reset;
	
	assign clk = CLOCK_50;
	assign reset = ~KEY[3];

	//Hex Displays
	reg [3:0]inHEX0;
	reg [3:0]inHEX1;
	reg [3:0]inHEX2;
	reg [3:0]inHEX3;
	reg [3:0]inHEX4;
	reg [3:0]inHEX5;
	
	reg [23:0] secretkey;
	//Seven Segment Displays Key
	SevenSegmentDisplayDecoder h0(HEX0, secretkey[3:0]);
	SevenSegmentDisplayDecoder h1(HEX1, secretkey[7:4]);
	SevenSegmentDisplayDecoder h2(HEX2, secretkey[11:8]);
	SevenSegmentDisplayDecoder h3(HEX3, secretkey[15:12]);
	SevenSegmentDisplayDecoder h4(HEX4, secretkey[19:16]);
	SevenSegmentDisplayDecoder h5(HEX5, secretkey[23:20]);
	
	reg [7:0] s_address, s_data;
	reg s_wren;
	reg [7:0] s_q; //f;
	s_memory S_RAM(.address(s_address), .clock(CLOCK_50), .data(s_data), .wren(s_wren), .q(s_q));
	
	reg [7:0] d_data;
	reg [4:0] d_address;
	reg d_wren;
	reg [7:0] d_q;
	d_memory Decrypt_RAM(.address(d_address), .clock(CLOCK_50), .data(d_data), .wren(d_wren), .q(d_q));
	
	reg [4:0] e_address;
	reg [7:0] e_q; //element_e;
	// e_memory_repeat Encrypt_ROM(.address(e_address), .clock(CLOCK_50), .q(e_q));
	// e_memory_task3_4 task3_message4(.address(e_address), .clock(CLOCK_50), .q(e_q));
	// e_memory_task3_5 task3_message5(.address(e_address), .clock(CLOCK_50), .q(e_q));
	// e_memory_task3_6 task3_message6(.address(e_address), .clock(CLOCK_50), .q(e_q));
	// e_memory_task3_7 task3_message7(.address(e_address), .clock(CLOCK_50), .q(e_q));
//	e_memory_task3_8 task3_message8(.address(e_address), .clock(CLOCK_50), .q(e_q));
	e_memory_test task3_message8(.address(e_address), .clock(CLOCK_50), .q(e_q));
	
	reg led0, led1;
	assign LEDR[0] = led0;
	assign LEDR[1] = led1;
	
	ksa_fsm fsm_core(
		.CLOCK_50(CLOCK_50), 	 // Clock pin
		.reset(~KEY[3]),
	   .s_q(s_q),         
		.e_q(e_q), 
		.s_address(s_address),
		.e_address(e_address),
		.d_address(d_address),
		.s_data(s_data),
		//e_data,
		.d_data(d_data),
		.secretkey(secretkey),
		.s_wren(s_wren),
		.d_wren(d_wren),
		.led0(led0),
		.led1(led1)
	 );
endmodule