library verilog;
use verilog.vl_types.all;
entity mulin_oneout is
    port(
        sig_mode        : in     vl_logic_vector(2 downto 0);
        square          : in     vl_logic_vector(15 downto 0);
        triangle        : in     vl_logic_vector(15 downto 0);
        sine            : in     vl_logic_vector(15 downto 0);
        sawtooth        : in     vl_logic_vector(15 downto 0);
        ECG             : in     vl_logic_vector(15 downto 0);
        sig_out         : out    vl_logic_vector(15 downto 0)
    );
end mulin_oneout;
