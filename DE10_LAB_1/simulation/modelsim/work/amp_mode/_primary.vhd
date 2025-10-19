library verilog;
use verilog.vl_types.all;
entity amp_mode is
    port(
        amp_set         : in     vl_logic_vector(2 downto 0);
        amp_val         : out    vl_logic_vector(7 downto 0)
    );
end amp_mode;
