module Crawler
(
	input logic clock,
	input logic OnOff,
	input logic load,
	input logic reset,
	input logic [BLOCKS * WIDTH - 1:0]data_in,
	//output logic [BLOCKS * WIDTH - 1:0]data_out,
	output logic [3:0] cat,
	output logic [6:0] seg
);

parameter BLOCKS = 16, WIDTH = 4;
//parameter [BLOCKS * WIDTH - 1:0]data_in = 64'h123456789ABCDEF0;
logic fiftyMHz, crawl_rate;
logic [BLOCKS * WIDTH - 1:0]data_out;

OnOffToggle OnOffToggle_inst
(
	.OnOff(OnOff) ,	// input  OnOff_sig
	.IN(clock) ,	// input  IN_sig
	.OUT(fiftyMHz) 	// output  OUT_sig
);

clockLadder32 #(5'd22) bit_clock22
(
	.clock(fiftyMHz) ,	// input  clock_sig
	.reset(reset) ,	// input  reset_sig
	.new_clock(crawl_rate) 	// output  new_clock_sig
);

CircularLeftShifter #(BLOCKS, WIDTH)CircularLeftShifter_inst
(
	.load(load) ,	// input  load_sig
	.clear(reset) ,	// input  clear_sig
	.clock(crawl_rate) ,	// input  clock_sig
	.data_in(data_in) ,	// input [((BLOCKS*WIDTH)-1):0] data_in_sig
	.data_out(data_out) 	// output [((BLOCKS*WIDTH)-1):0] data_out_sig
);

muxSevenSeg muxSevenSeg_inst
(
	.clock(clock) ,	// input  clock_sig
	.HEX0(data_out [3:0]) ,	// input [3:0] HEX0_sig
	.HEX1(data_out [7:4]) ,	// input [3:0] HEX1_sig
	.HEX2(data_out [11:8]) ,	// input [3:0] HEX2_sig
	.HEX3(data_out [15:12]) ,	// input [3:0] HEX3_sig
	.load(crawl_rate) ,	// input  load_sig
	.reset(reset) ,	// input  reset_sig
	.seg(seg) ,	// output [6:0] seg_sig
	.cat(cat) 	// output [3:0] cat_sig
);

endmodule
