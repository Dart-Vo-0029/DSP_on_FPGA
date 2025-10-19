module LAB_1(
input clk,
input rst_n,
input [2:0]wave_mode,
input [2:0]ampli_lvl,
input [1:0]freq_sel,
input noise_sel,

output [6:0] HEX5,
output [6:0] HEX4,
output [6:0] HEX3,
output [6:0] HEX2,
output [6:0] HEX1,
output [6:0] HEX0,

output [15:0] data_out,
inout  AUD_ADCLRCK,
input  AUD_ADCDAT,
inout  AUD_DACLRCK,
output AUD_DACDAT,
output AUD_XCK,
inout  AUD_BCLK,
output AUD_I2C_SCLK,
inout  AUD_I2C_SDAT,
//output AUD_MUTE
output [3:0] LED,
output main_clk,
output audio_clk
);
wire [7:0] boost_val ;
wire  [15:0] data;
wire  [15:0] data_sq;
wire  [15:0] data_tr;
wire  [15:0] data_sa;
wire  [15:0] data_si;
wire  [15:0] data_ec;
wire  [15:0] data_no;
wire adj_clk;
//wire [6:0] tmp_hex[5:0];
wire [3:0] freq_val[2:0];

wire [1:0] sample_end;
wire [1:0] sample_req;
wire [15:0] audio_output;
wire [15:0] audio_input;
wire [15:0] audio_final;


clk_div clk_conf(
.clk_50(clk),
.rst(rst_n),
.freq_adj(freq_sel),

.clk_out(adj_clk),
.hex2(freq_val[2]),
.hex1(freq_val[1]),
.hex0(freq_val[0]),
.audio_clk(audio_clk),
.main_clk(main_clk)
);
// all waves can change from adj_clk to audio_clk
square_wave square_blk(.clk_use(adj_clk),.sample_req(	sample_req), .sig_out(data_sq)); 
triangle_wave triangle_blk(.clk_use(adj_clk),.sample_req(sample_req), .sig_out(data_tr));
sawtooth_wave sawtooth_blk( .clk_use(adj_clk),.sample_req(sample_req), .sig_out(data_sa));
sine_wave sine_blk( .clk_use(adj_clk),.sample_req(sample_req), .sig_out(data_si));
ecg_wave ecg_blk( .clk_use(adj_clk),.sample_req(sample_req), .sig_out(data_ec));
noise_wave noise_blk( .clk_use(adj_clk), .sig_out(data_no));

Hex_display inst_hexsq(
.name_val(wave_mode),
.amp_hex(ampli_lvl), 
.freq_hex2(freq_val[2]),
.freq_hex1(freq_val[1]),
.freq_hex0(freq_val[0]),
.out_hex5(HEX5),
.out_hex4(HEX4),
.out_hex3(HEX3),
.out_hex2(HEX2),
.out_hex1(HEX1),
.out_hex0(HEX0)
);

//

i2c_config inst_i2c (
    .clk (main_clk),
    .reset (~rst_n),
	 .amp_sig(boost_val),
    .i2c_sclk (AUD_I2C_SCLK),
    .i2c_sdat (AUD_I2C_SDAT),
    .status (LED)
);
assign AUD_XCK = audio_clk;
//assign AUD_MUTE = (SW != 4'b0);
mulin_oneout inst_mux(
    .sig_mode(wave_mode),
    .square(data),
    .triangle(data_tr),
    .sine(data_si),
    .sawtooth(data_sa),
	 .ECG(data_ec),
    .sig_out(data)
);
piso_converter inst_piso(//
    .clk (audio_clk),
    .reset (~rst_n),
    .sample_end (sample_end),
    .sample_req (sample_req),
    .audio_output (audio_output),
    .audio_input (audio_input),
    .channel_sel (2'b10),

    .AUD_ADCLRCK (AUD_ADCLRCK),
    .AUD_ADCDAT (AUD_ADCDAT),
    .AUD_DACLRCK (AUD_DACLRCK),
    .AUD_DACDAT (AUD_DACDAT),
    .AUD_BCLK (AUD_BCLK)
);

amp_mode inst_amp(
.amp_set(ampli_lvl),
.amp_val(boost_val)
);

add_signal inst_add(
.sel(noise_sel),
.sig_in(data),
.noise(data_no),
.sig_out(audio_output)
);
assign data_out = audio_output;
endmodule