library ieee;
use ieee.std_logic_1164.all;

entity tb_gates is
end tb_gates;

architecture tb of tb_gates is

    component gates
        port (a     : in std_logic;
              b     : in std_logic;
              y_and : out std_logic;
              x_or  : out std_logic;
              z_xor : out std_logic);
    end component;

    signal sig_a     : std_logic;
    signal sig_b     : std_logic;
    signal sig_y_and : std_logic;
    signal sig_x_or  : std_logic;
    signal sig_z_xor : std_logic;

begin

    dut : gates
    port map (a     => sig_a,
              b     => sig_b,
              y_and => sig_y_and,
              x_or  => sig_x_or,
              z_xor => sig_z_xor);

    stimuli : process
    begin
        -- ***EDIT*** Adapt initialization as needed
        sig_a <= '0';
        sig_b <= '0';
        
        wait for 100 ns;
        
        sig_a <= '1';
        
        wait for 100 ns;
        
        sig_b <= '1';

        -- ***EDIT*** Add stimuli here

        wait;
    end process;

end tb;

-- Configuration block below is required by some simulators. Usually no need to edit.

configuration cfg_tb_gates of tb_gates is
    for tb
    end for;
end cfg_tb_gates;