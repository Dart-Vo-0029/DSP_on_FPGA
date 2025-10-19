library verilog;
use verilog.vl_types.all;
entity sine_wave is
    port(
        clk_use         : in     vl_logic;
        sample_req      : in     vl_logic;
        sig_out         : out    vl_logic_vector(15 downto 0)
    );
end sine_wave;
