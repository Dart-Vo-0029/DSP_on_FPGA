library verilog;
use verilog.vl_types.all;
entity add_signal is
    port(
        sel             : in     vl_logic;
        sig_in          : in     vl_logic_vector(23 downto 0);
        noise           : in     vl_logic_vector(23 downto 0);
        sig_out         : out    vl_logic_vector(23 downto 0)
    );
end add_signal;
