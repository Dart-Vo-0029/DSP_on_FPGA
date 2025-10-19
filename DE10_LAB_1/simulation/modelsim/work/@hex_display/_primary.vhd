library verilog;
use verilog.vl_types.all;
entity Hex_display is
    port(
        name_val        : in     vl_logic_vector(1 downto 0);
        amp_hex         : in     vl_logic_vector(2 downto 0);
        freq_hex2       : in     vl_logic_vector(3 downto 0);
        freq_hex1       : in     vl_logic_vector(3 downto 0);
        freq_hex0       : in     vl_logic_vector(3 downto 0);
        out_hex5        : out    vl_logic_vector(6 downto 0);
        out_hex4        : out    vl_logic_vector(6 downto 0);
        out_hex3        : out    vl_logic_vector(6 downto 0);
        out_hex2        : out    vl_logic_vector(6 downto 0);
        out_hex1        : out    vl_logic_vector(6 downto 0);
        out_hex0        : out    vl_logic_vector(6 downto 0)
    );
end Hex_display;
