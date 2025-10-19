module noise_wave(
    input  wire clk_use,
    output reg [15:0] sig_out
);

    reg [7:0] noise_lut [0:99];

    // Pseudo-random 8-bit pattern (generated offline)
    initial begin
         noise_lut[0]  = 8'hD3;  	
			noise_lut[1]  = 8'h48;  
			noise_lut[2]  = 8'h8F;  
			noise_lut[3]  = 8'h22;  
			noise_lut[4]  = 8'h65;  
			noise_lut[5]  = 8'hAE;  
			noise_lut[6]  = 8'h39;  
			noise_lut[7]  = 8'hC0;  
			noise_lut[8]  = 8'hF7;  
			noise_lut[9]  = 8'h76;  
			noise_lut[10] = 8'hE4;  
			noise_lut[11] = 8'h5B;  
			noise_lut[12] = 8'hB7;  
			noise_lut[13] = 8'h16;  
			noise_lut[14] = 8'h82;  
			noise_lut[15] = 8'h41;  
			noise_lut[16] = 8'h25;  
			noise_lut[17] = 8'hCA;  
			noise_lut[18] = 8'h71;  
			noise_lut[19] = 8'hDF;  
			noise_lut[20] = 8'h59;  
			noise_lut[21] = 8'h92;  
			noise_lut[22] = 8'h07;  
			noise_lut[23] = 8'hA1;  
			noise_lut[24] = 8'h31;  
			noise_lut[25] = 8'h86;  
			noise_lut[26] = 8'h4C;  
			noise_lut[27] = 8'hD8;  
			noise_lut[28] = 8'h6C;  
			noise_lut[29] = 8'hFD;  
			noise_lut[30] = 8'h35;  
			noise_lut[31] = 8'hBC;  
			noise_lut[32] = 8'h19;  
			noise_lut[33] = 8'h95;  
			noise_lut[34] = 8'h5D;  
			noise_lut[35] = 8'hF4;  
			noise_lut[36] = 8'h75;  
			noise_lut[37] = 8'hAF;  
			noise_lut[38] = 8'h27;  
			noise_lut[39] = 8'h81;  
			noise_lut[40] = 8'h44;  
			noise_lut[41] = 8'hFC;  
			noise_lut[42] = 8'h66;  
			noise_lut[43] = 8'hC7;  
			noise_lut[44] = 8'h58;  
			noise_lut[45] = 8'h89;  
			noise_lut[46] = 8'h2A;  
			noise_lut[47] = 8'hB5;  
			noise_lut[48] = 8'h13;  
			noise_lut[49] = 8'hA3;  
			noise_lut[50] = 8'h33;  
			noise_lut[51] = 8'hCC;  
			noise_lut[52] = 8'h7A;  
			noise_lut[53] = 8'hF1;  
			noise_lut[54] = 8'h61;  
			noise_lut[55] = 8'hBE;  
			noise_lut[56] = 8'h2B;  
			noise_lut[57] = 8'h8E;  
			noise_lut[58] = 8'h05;  
			noise_lut[59] = 8'h9C;  
			noise_lut[60] = 8'h3C;  
			noise_lut[61] = 8'hA9;  
			noise_lut[62] = 8'h11;  
			noise_lut[63] = 8'hD9;  
			noise_lut[64] = 8'h77;  
			noise_lut[65] = 8'h94;  
			noise_lut[66] = 8'h37;  
			noise_lut[67] = 8'hC5;  
			noise_lut[68] = 8'h0C;  
			noise_lut[69] = 8'hE5;  
			noise_lut[70] = 8'h67;  
			noise_lut[71] = 8'hA6;  
			noise_lut[72] = 8'h46;  
			noise_lut[73] = 8'hED;  
			noise_lut[74] = 8'h50;  
			noise_lut[75] = 8'hD1;  
			noise_lut[76] = 8'h17;  
			noise_lut[77] = 8'hAC;  
			noise_lut[78] = 8'h2E;  
			noise_lut[79] = 8'hBF;  
			noise_lut[80] = 8'h79;  
			noise_lut[81] = 8'hFE;  
			noise_lut[82] = 8'h62;  
			noise_lut[83] = 8'hC6;  
			noise_lut[84] = 8'h1F;  
			noise_lut[85] = 8'h84;  
			noise_lut[86] = 8'h4B;  
			noise_lut[87] = 8'hDB;  
			noise_lut[88] = 8'h6E;  
			noise_lut[89] = 8'hF0;  
			noise_lut[90] = 8'h36;  
			noise_lut[91] = 8'hA4;  
			noise_lut[92] = 8'h08;  
			noise_lut[93] = 8'h8C;  
			noise_lut[94] = 8'h42;  
			noise_lut[95] = 8'hE8;  
			noise_lut[96] = 8'h69;  
			noise_lut[97] = 8'hBB;  
			noise_lut[98] = 8'h28;  
			noise_lut[99] = 8'h91;  
    end

    reg [6:0] addr=0;

    always @(posedge clk_use) begin
			if(addr<7'd100)begin
				sig_out <={noise_lut[addr],8'd0};
            addr <= addr + 1'b1;
				end
			else addr<=0;
			end
endmodule
