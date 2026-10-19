module CircularLeftShifter_tb;

parameter BLOCKS = 4, WIDTH = 4;

logic clock;
logic clear;
logic load;
logic [(BLOCKS * WIDTH) - 1:0] data_in;
logic [(BLOCKS * WIDTH) - 1:0] data_out;

//DUT Instantiation
CircularLeftShifter CLS_DUT
(
	.load(load) ,	// input  load_sig
	.clear(clear) ,	// input  clear_sig
	.clock(clock) ,	// input  clock_sig
	.data_in(data_in) ,	// input [((BLOCKS*WIDTH)-1):0] data_in_sig
	.data_out(data_out) 	// output [((BLOCKS*WIDTH)-1):0] data_out_sig
);

initial begin
clock = 0;
end

always #5 clock = ~clock;

initial begin

//Test if clear works
clear = 0; load = 1; data_in = 16'habcd;
@(negedge clock);
#1

if(data_out == 0) begin
$display("PASS!");
end
else begin
$display("FAIL!!!! | TIME = %t", $time);
end

//Testing if load works
clear = 1; load = 0; data_in = 16'habcd;
@(negedge clock);
#1

if(data_out == 16'habcd)begin
$display("PASS!");
end
else begin
$display("FAIL!!! | TIME = %t", $time);
end

//Testing CLS Behavior
clear = 1; load = 1;
@(negedge clock);
#1

if(data_out == 16'hbcda)begin
$display("SHIFT WORKS | PASS!");
end
else begin
$display("FAIL!!! | TIME = %t", $time);
end

end
endmodule