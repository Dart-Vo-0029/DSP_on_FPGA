module amp_mode(
input [2:0] amp_set,
output [7:0] amp_val
//output [2:0] level_vol
);
reg [4:0] vol;
always@(*)
case(amp_set)
	3'd0 : vol =5'd4;
	3'd1 : vol =5'd7;
	3'd2 : vol =5'd10;
	3'd3 : vol =5'd13;
	3'd4 : vol =5'd16;
	3'd5 : vol =5'd19;
	3'd6 : vol =5'd22;
	3'd7 : vol =5'd25;
endcase

//the volume level, level 0 to level 9,
//the higher the level, the greater the sound
//assign level_vol = (vol - 4) / 3;
assign amp_val = vol + 96;

endmodule