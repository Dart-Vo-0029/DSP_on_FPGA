library verilog;
use verilog.vl_types.all;
entity clk_div is
    port(
        clk_50          : in     vl_logic;
        rst             : in     vl_logic;
        freq_adj        : in     vl_logic_vector(1 downto 0);
        clk_out         : out    vl_logic;
        hex2            : out    vl_logic_vector(3 downto 0);
        hex1            : out    vl_logic_vector(3 downto 0);
        hex0            : out    vl_logic_vector(3 downto 0);
        audio_clk       : out    vl_logic;
        main_clk        : out    vl_logic
    );
end clk_div;
