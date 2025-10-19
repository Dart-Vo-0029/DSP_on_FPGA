`timescale 1ns/1ps

module tb_top_wave_1();

  // Inputs
  reg clk;
  reg rst_n;
  reg [2:0] wave_mode;
  reg [2:0] ampli_lvl;
  reg [1:0] freq_sel;
  reg noise_sel;

  // Outputs
  wire [6:0] HEX5, HEX4, HEX3, HEX2, HEX1, HEX0;
  wire [15:0] data_out;
  wire [3:0] LED;
  wire main_clk;
  wire audio_clk;

  // I2S interface signals (left unconnected)
  wire AUD_ADCLRCK;
  wire AUD_ADCDAT;
  wire AUD_DACLRCK;
  wire AUD_DACDAT;
  wire AUD_XCK;
  wire AUD_BCLK;
  wire AUD_I2C_SCLK;
  wire AUD_I2C_SDAT;

  // Instantiate DUT
  LAB_1 dut (
    .clk(clk),
    .rst_n(rst_n),
    .wave_mode(wave_mode),
    .ampli_lvl(ampli_lvl),
    .freq_sel(freq_sel),
    .noise_sel(noise_sel),

    .HEX5(HEX5),
    .HEX4(HEX4),
    .HEX3(HEX3),
    .HEX2(HEX2),
    .HEX1(HEX1),
    .HEX0(HEX0),

    .data_out(data_out),

    .AUD_ADCLRCK(AUD_ADCLRCK),
    .AUD_ADCDAT(AUD_ADCDAT),
    .AUD_DACLRCK(AUD_DACLRCK),
    .AUD_DACDAT(AUD_DACDAT),
    .AUD_XCK(AUD_XCK),
    .AUD_BCLK(AUD_BCLK),
    .AUD_I2C_SCLK(AUD_I2C_SCLK),
    .AUD_I2C_SDAT(AUD_I2C_SDAT),

    .LED(LED),
    .main_clk(main_clk),
    .audio_clk(audio_clk)
  );

  // Clock generation: 50 MHz
  initial begin
    clk = 0;
    forever #10 clk = ~clk; // 20 ns period = 50 MHz
  end

  // Reset and stimulus
  initial begin
    rst_n = 0;
    wave_mode = 3'd0;
    ampli_lvl = 3'd0;
    freq_sel  = 2'd0;
    noise_sel = 0;

    #200;         // Hold reset
    rst_n = 1;

    // Sweep amplitude levels
    repeat (3) begin
      #200000 ampli_lvl = ampli_lvl + 1;
    end

    // Sweep through waveform modes
    repeat (5) begin
      #400000 ;//wave_mode = wave_mode + 1;
    end

    // Change frequency and enable noise
    #500000 freq_sel = 2'd1;
    #500000 noise_sel = 1;

    // Final stop
    #200000;
    $display("Simulation finished.");
    $stop;
  end

  // Monitor output for debugging
  initial begin
    $dumpfile("lab1_tb.vcd");
    $dumpvars(0, tb_LAB_1);
    $monitor("T=%0t | mode=%0d amp=%0d freq=%0d noise=%b | data_out=%h",
              $time, wave_mode, ampli_lvl, freq_sel, noise_sel, data_out);
  end

endmodule
