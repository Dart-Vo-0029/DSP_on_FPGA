library verilog;
use verilog.vl_types.all;
entity LAB_1 is
    port(
        clk             : in     vl_logic;
        rst_n           : in     vl_logic;
        wave_mode       : in     vl_logic_vector(2 downto 0);
        ampli_lvl       : in     vl_logic_vector(2 downto 0);
        freq_sel        : in     vl_logic_vector(1 downto 0);
        noise_sel       : in     vl_logic;
        HEX5            : out    vl_logic_vector(6 downto 0);
        HEX4            : out    vl_logic_vector(6 downto 0);
        HEX3            : out    vl_logic_vector(6 downto 0);
        HEX2            : out    vl_logic_vector(6 downto 0);
        HEX1            : out    vl_logic_vector(6 downto 0);
        HEX0            : out    vl_logic_vector(6 downto 0);
        data_out        : out    vl_logic_vector(15 downto 0);
        AUD_ADCLRCK     : inout  vl_logic;
        AUD_ADCDAT      : in     vl_logic;
        AUD_DACLRCK     : inout  vl_logic;
        AUD_DACDAT      : out    vl_logic;
        AUD_XCK         : out    vl_logic;
        AUD_BCLK        : inout  vl_logic;
        AUD_I2C_SCLK    : out    vl_logic;
        AUD_I2C_SDAT    : inout  vl_logic;
        LED             : out    vl_logic_vector(3 downto 0);
        main_clk        : out    vl_logic;
        audio_clk       : out    vl_logic
    );
end LAB_1;
