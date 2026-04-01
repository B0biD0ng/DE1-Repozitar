library ieee;
use ieee.std_logic_1164.all;

entity tb_4b_comparator is
end tb_4b_comparator;

architecture tb of tb_4b_comparator is

    component comparator_4b
        port (A      : in std_logic_vector (3 downto 0);
              B      : in std_logic_vector (3 downto 0);
              a_gt   : out std_logic;
              b_gt   : out std_logic;
              a_b_eq : out std_logic;
              a_lo   : out std_logic;
              b_lo   : out std_logic);
    end component;

    signal A      : std_logic_vector (3 downto 0);
    signal B      : std_logic_vector (3 downto 0);
    signal a_gt   : std_logic;
    signal b_gt   : std_logic;
    signal a_b_eq : std_logic;
    signal a_lo   : std_logic;
    signal b_lo   : std_logic;

begin

    dut : comparator_4b
    port map (A      => A,
              B      => B,
              a_gt   => a_gt,
              b_gt   => b_gt,
              a_b_eq => a_b_eq,
              a_lo   => a_lo,
              b_lo   => b_lo);

    stimuli : process
    begin
        -- ***EDIT*** Adapt initialization as needed
        A <= (others => '0');
        B <= (others => '0');

        -- ***EDIT*** Add stimuli here

        wait;
    end process;

end tb;

-- Configuration block below is required by some simulators. Usually no need to edit.

configuration cfg_tb_4b_comparator of tb_4b_comparator is
    for tb
    end for;
end cfg_tb_4b_comparator;