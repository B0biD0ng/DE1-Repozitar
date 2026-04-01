-- Testbench automatically generated online
-- at https://vhdl.lapinoo.net
-- Generation date : Wed, 25 Feb 2026 16:43:24 GMT
-- Request id : cfwk-fed377c2-699f26ac20e13

library ieee;
use ieee.std_logic_1164.all;

entity tb_comparator_4b is
end tb_comparator_4b;

architecture tb of tb_comparator_4b is

    component comparator_4b
        port (a      : in std_logic_vector (3 downto 0  );
              b      : in std_logic_vector (3 downto 0  );
              a_gt   : out std_logic;
              b_gt   : out std_logic;
              a_b_eq : out std_logic;
              a_lo   : out std_logic;
              b_lo   : out std_logic);
    end component;

    signal a      : std_logic_vector (3 downto 0  );
    signal b      : std_logic_vector (3 downto 0  );
    signal a_gt   : std_logic;
    signal b_gt   : std_logic;
    signal a_b_eq : std_logic;
    signal a_lo   : std_logic;
    signal b_lo   : std_logic;

begin

    dut : comparator_4b
    port map (a      => a,
              b      => b,
              a_gt   => a_gt,
              b_gt   => b_gt,
              a_b_eq => a_b_eq,
              a_lo   => a_lo,
              b_lo   => b_lo);

    stimuli : process
    begin
        -- ***EDIT*** Adapt initialization as needed
        a <= (others => '0');
        b <= (others => '0');

        -- ***EDIT*** Add stimuli here

        wait;
    end process;

end tb;

-- Configuration block below is required by some simulators. Usually no need to edit.

configuration cfg_tb_comparator_4b of tb_comparator_4b is
    for tb
    end for;
end cfg_tb_comparator_4b;