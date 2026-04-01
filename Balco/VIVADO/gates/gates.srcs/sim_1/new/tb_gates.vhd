library ieee;
use ieee.std_logic_1164.all;

entity tb_gates is
end tb_gates;

architecture tb of tb_gates is

    component gates
        port (a     : in  std_logic;
              b     : in  std_logic;
              y_and : out std_logic;
              y_or  : out std_logic;
              y_xor : out std_logic);
    end component;

    signal sig_a     : std_logic;
    signal sig_b     : std_logic;
    signal sig_y_and : std_logic;
    signal sig_y_or  : std_logic;
    signal sig_y_xor : std_logic;

begin

    dut : gates
    port map (a     => sig_a,
              b     => sig_b,
              y_and => sig_y_and,
              y_or  => sig_y_or,
              y_xor => sig_y_xor);

    stimuli : process
    begin
        report "Test start." severity note;
        
        -- vstup (0;0)
        sig_a <= '0';
        sig_b <= '0';
        wait for 100 ns;
        assert(sig_y_and = '0') report "Chyba výstupu AND (0;0)" severity error;
        assert(sig_y_or = '0') report "Chyba výstupu OR (0;0)" severity error;
        assert(sig_y_xor = '1') report "Chyba výstupu XOR (0;0)" severity error;

        sig_a <= '0';
        sig_b <= '1';
        wait for 100 ns;
        assert(sig_y_and = '0') report "Chyba výstupu AND (0;1)" severity error;
        assert(sig_y_or = '1') report "Chyba výstupu OR (0;1)" severity error;
        assert(sig_y_xor = '1') report "Chyba výstupu XOR (0;1)" severity error;


        sig_a <= '1';
        sig_b <= '0';
        wait for 100 ns;
        assert(sig_y_and = '0') report "Chyba výstupu AND (1;0)" severity error;
        assert(sig_y_or = '1') report "Chyba výstupu OR (1;0)" severity error;
        assert(sig_y_xor = '1') report "Chyba výstupu XOR (1;0)" severity error;


        sig_a <= '1';
        sig_b <= '1';
        wait for 100 ns;
        assert(sig_y_and = '1') report "Chyba výstupu AND (1;1)" severity error;
        assert(sig_y_or = '1') report "Chyba výstupu OR (1;1)" severity error;
        assert(sig_y_xor = '0') report "Chyba výstupu XOR (1;1)" severity error;

        wait;
    end process;

end tb;



configuration cfg_tb_gates of tb_gates is
    for tb
    end for;
end cfg_tb_gates;