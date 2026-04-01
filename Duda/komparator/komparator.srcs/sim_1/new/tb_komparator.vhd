

library ieee;
use ieee.std_logic_1164.all;

entity tb_komparator is
end tb_komparator;

architecture tb of tb_komparator is

    component komparator
        port (A        : in std_logic_vector (2-1 downto 0);
              B        : in std_logic_vector (2-1 downto 0);
              b_gt     : out std_logic;
              b_a_eq   : out std_logic;
              a_gt     : out std_logic;
              b_gt_sop : out std_logic);
    end component;

    signal A        : std_logic_vector (2-1 downto 0);
    signal B        : std_logic_vector (2-1 downto 0);
    signal b_gt     : std_logic;
    signal b_a_eq   : std_logic;
    signal a_gt     : std_logic;
    signal b_gt_sop : std_logic;

begin

    dut : komparator
    port map (A        => A,
              B        => B,
              b_gt     => b_gt,
              b_a_eq   => b_a_eq,
              a_gt     => a_gt,
              b_gt_sop => b_gt_sop);

    stimuli : process
    begin
    report "simulation started";
    
        -- ***EDIT*** Adapt initialization as needed
        A <= (others => '0');
        B <= (others => '0');

A <= "00"; B <= "00"; wait for 10 ns;
assert (b_gt = '0') and (b_a_eq = '1') and (a_gt = '0') and (b_gt_sop = '0')
report "Simulation ERROR!" severity error;
wait for 10 ns;

A <= "00"; B <= "00"; wait for 10 ns;
assert (b_gt = '1') and (b_a_eq = '0') and (a_gt = '0') and (b_gt_sop = '1')
report "Simulation ERROR!" severity error;
wait for 10 ns;

A <= "00"; B <= "00"; wait for 10 ns;
assert (b_gt = '1') and (b_a_eq = '1') and (a_gt = '1') and (b_gt_sop = '1')
report "Simulation ERROR!" severity error;
wait for 10 ns;

A <= "00"; B <= "00"; wait for 10 ns;
assert (b_gt = '1') and (b_a_eq = '1') and (a_gt = '0') and (b_gt_sop = '1')
report "Simulation ERROR!" severity error;
wait for 10 ns;

A <= "00"; B <= "00"; wait for 10 ns;
assert (b_gt = '0') and (b_a_eq = '0') and (a_gt = '0') and (b_gt_sop = '0')
report "Simulation ERROR!" severity error;
wait for 10 ns;

A <= "00"; B <= "00"; wait for 10 ns;
assert (b_gt = '0') and (b_a_eq = '0') and (a_gt = '0') and (b_gt_sop = '1')
report "Simulation ERROR!" severity error;
wait for 10 ns;

A <= "00"; B <= "00"; wait for 10 ns;
assert (b_gt = '0') and (b_a_eq = '1') and (a_gt = '0') and (b_gt_sop = '1')
report "Simulation ERROR!" severity error;
wait for 10 ns;

A <= "00"; B <= "00"; wait for 10 ns;
assert (b_gt = '1') and (b_a_eq = '0') and (a_gt = '1') and (b_gt_sop = '0')
report "Simulation ERROR!" severity error;
wait for 10 ns;

A <= "00"; B <= "00"; wait for 10 ns;
assert (b_gt = '1') and (b_a_eq = '1') and (a_gt = '0') and (b_gt_sop = '0')
report "Simulation ERROR!" severity error;
wait for 10 ns;

A <= "00"; B <= "00"; wait for 10 ns;
assert (b_gt = '0') and (b_a_eq = '0') and (a_gt = '1') and (b_gt_sop = '1')
report "Simulation ERROR!" severity error;
wait for 10 ns;

A <= "00"; B <= "00"; wait for 10 ns;
assert (b_gt = '0') and (b_a_eq = '1') and (a_gt = '1') and (b_gt_sop = '1')
report "Simulation ERROR!" severity error;
wait for 10 ns;

A <= "00"; B <= "00"; wait for 10 ns;
assert (b_gt = '1') and (b_a_eq = '1') and (a_gt = '1') and (b_gt_sop = '0')
report "Simulation ERROR!" severity error;
wait for 10 ns;
        -- ***EDIT*** Add stimuli here

        wait;
    end process;

end tb;

-- Configuration block below is required by some simulators. Usually no need to edit.

configuration cfg_tb_komparator of tb_komparator is
    for tb
    end for;
end cfg_tb_komparator;