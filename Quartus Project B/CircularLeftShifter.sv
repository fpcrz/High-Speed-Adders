module CircularLeftShifter #(parameter BLOCKS = 4, parameter WIDTH = 4)
(
	input logic load,
	input logic clear,
	input logic clock,
	input logic [(BLOCKS * WIDTH) - 1:0] data_in,
	output logic [(BLOCKS * WIDTH) - 1:0] data_out
);

always_ff @(negedge clock, negedge clear) begin
	
	//When clear = 0, data_out = 0
	if(!clear)begin
		data_out <= 0;
	end
	else begin
	
		//Load behavior
		if(!load)begin
			data_out <= data_in;
		end
	
		//Circular Shift Behavior
		if(load)begin
			data_out [WIDTH - 1:0] <= data_out [BLOCKS * WIDTH - 1: (BLOCKS * WIDTH) - WIDTH];
			data_out [(BLOCKS * WIDTH) - 1: WIDTH] <= data_out [(BLOCKS * WIDTH - 1) - WIDTH: 0];
		end
	end
	
end

endmodule