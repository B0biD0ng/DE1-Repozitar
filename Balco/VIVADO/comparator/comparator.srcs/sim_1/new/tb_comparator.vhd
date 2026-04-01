library ieee;
use ieee.std_logic_1164.all;

entity tb_comparator is
end tb_comparator;

architecture tb of tb_comparator is

    component comparator
        port (A        : in std_logic_vector (1 downto 0);
              B        : in std_logic_vector (1 downto 0);
              b_gt     : out std_logic;
              b_a_eq   : out std_logic;
              a_gt     : out std_logic;
              b_gt_sop : out std_logic);
    end component;

    signal A        : std_logic_vector (1 downto 0);
    signal B        : std_logic_vector (1 downto 0);
    signal b_gt     : std_logic;
    signal b_a_eq   : std_logic;
    signal a_gt     : std_logic;
    signal b_gt_sop : std_logic;

begin

    dut : comparator
    port map (A        => A,
              B        => B,
              b_gt     => b_gt,
              b_a_eq   => b_a_eq,
              a_gt     => a_gt,
              b_gt_sop => b_gt_sop);

    stimuli : process
    begin
        -- ***EDIT*** Adapt initialization as needed
        A <= (others => '0');
        B <= (others => '0');

        -- ***EDIT*** Add stimuli here
        report "Test Start" severity note;
    
       A <= "00"; B <= "00"; wait for 10 ns;
       assert (b_gt = '0') and (b_a_eq = '1') and (a_gt = '0') and (b_gt_sop = '0') report "simulation ERROR! 0000" severity error;
       wait for 10 ns;
       
       A <= "00"; B <= "10"; wait for 10 ns;
       assert (b_gt = '1') and (b_a_eq = '0') and (a_gt = '0') and (b_gt_sop = '1') report "simulation ERROR! 0010" severity error;
       wait for 10 ns;
       
       A <= "00"; B <= "01"; wait for 10 ns;
       assert (b_gt = '1') and (b_a_eq = '0') and (a_gt = '0') and (b_gt_sop = '1') report "simulation ERROR! 0001" severity error;
       wait for 10 ns;
       
       A <= "00"; B <= "11"; wait for 10 ns;
       assert (b_gt = '1') and (b_a_eq = '0') and (a_gt = '0') and (b_gt_sop = '1') report "simulation ERROR! 0011" severity error;
       wait for 10 ns;
       
       A <= "01"; B <= "00"; wait for 10 ns;
       assert (b_gt = '0') and (b_a_eq = '0') and (a_gt = '1') and (b_gt_sop = '0') report "simulation ERROR! 0100" severity error;
       wait for 10 ns;
       
       A <= "01"; B <= "01"; wait for 10 ns;
       assert (b_gt = '0') and (b_a_eq = '1') and (a_gt = '0') and (b_gt_sop = '0') report "simulation ERROR! 0101" severity error;
       wait for 10 ns;
       
       A <= "01"; B <= "11"; wait for 10 ns;
       assert (b_gt = '1') and (b_a_eq = '0') and (a_gt = '0') and (b_gt_sop = '1') report "simulation ERROR! 0111" severity error;
       wait for 10 ns;
       
       A <= "01"; B <= "10"; wait for 10 ns;
       assert (b_gt = '1') and (b_a_eq = '0') and (a_gt = '0') and (b_gt_sop = '1') report "simulation ERROR! 0110" severity error;
       wait for 10 ns;
       
       A <= "10"; B <= "00"; wait for 10 ns;
       assert (b_gt = '0') and (b_a_eq = '0') and (a_gt = '1') and (b_gt_sop = '0') report "simulation ERROR! 1000" severity error;
       wait for 10 ns;
       
       A <= "10"; B <= "01"; wait for 10 ns;
       assert (b_gt = '0') and (b_a_eq = '0') and (a_gt = '1') and (b_gt_sop = '0') report "simulation ERROR! 1001" severity error;
       wait for 10 ns;
       
       A <= "10"; B <= "10"; wait for 10 ns;
       assert (b_gt = '0') and (b_a_eq = '1') and (a_gt = '0') and (b_gt_sop = '0') report "simulation ERROR! 1010" severity error;
       wait for 10 ns;
       
       A <= "10"; B <= "11"; wait for 10 ns;
       assert (b_gt = '1') and (b_a_eq = '0') and (a_gt = '0') and (b_gt_sop = '1') report "simulation ERROR! 1011" severity error;
       wait for 10 ns;
       
       A <= "11"; B <= "00"; wait for 10 ns;
       assert (b_gt = '0') and (b_a_eq = '0') and (a_gt = '1') and (b_gt_sop = '0') report "simulation ERROR! 1100" severity error;
       wait for 10 ns;
       
       A <= "11"; B <= "01"; wait for 10 ns;
       assert (b_gt = '0') and (b_a_eq = '0') and (a_gt = '1') and (b_gt_sop = '0') report "simulation ERROR! 1101" severity error;
       wait for 10 ns;
       
       A <= "11"; B <= "10"; wait for 10 ns;
       assert (b_gt = '0') and (b_a_eq = '0') and (a_gt = '1') and (b_gt_sop = '0') report "simulation ERROR! 1110" severity error;
       wait for 10 ns;
       
       A <= "11"; B <= "11"; wait for 10 ns;
       assert (b_gt = '0') and (b_a_eq = '1') and (a_gt = '0') and (b_gt_sop = '0') report "simulation ERROR! 1111" severity error;
       wait for 10 ns;
    
        wait;
    end process;

end tb;

-- Configuration block below is required by some simulators. Usually no need to edit.

configuration cfg_tb_comparator of tb_comparator is
    for tb
    end for;
end cfg_tb_comparator;