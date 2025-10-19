library verilog;
use verilog.vl_types.all;
entity noise_wave is
    port(
        clk_use         : in     vl_logic;
        sig_out         : out    vl_logic_vector(15 downto 0)
    );
end noise_wave;
