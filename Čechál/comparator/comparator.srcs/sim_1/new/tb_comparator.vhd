library ieee;
use ieee.std_logic_1164.all;

entity tb_comparator is
end tb_comparator;

architecture tb of tb_comparator is

    component comparator
        port (a        : in std_logic_vector (2-1 downto 0);
              b        : in std_logic_vector (2-1 downto 0);
              b_gt     : out std_logic;
              b_a_eq   : out std_logic;
              a_gt     : out std_logic;
              b_gt_sop : out std_logic);
    end component;

    signal sig_a        : std_logic_vector (2-1 downto 0);
    signal sig_b        : std_logic_vector (2-1 downto 0);
    signal b_gt     : std_logic;
    signal b_a_eq   : std_logic;
    signal a_gt     : std_logic;
    signal b_gt_sop : std_logic;

begin

    dut : comparator
    port map (a        => sig_a,
              b        => sig_b,
              b_gt     => b_gt,
              b_a_eq   => b_a_eq,
              a_gt     => a_gt,
              b_gt_sop => b_gt_sop);

    stimuli : process begin
        -- ***EDIT*** Adapt initialization as needed
        sig_a <= (others => '0');
        sig_b <= (others => '0');
        
        
        sig_a <= "00"; sig_b <= "00"; wait for 10 ns;
        assert (b_gt = '0') and (b_a_eq = '1') and (a_gt = '0') and (b_gt_sop = '0');
            report "simulation error!" severity error;
        wait for 10 ns;
        
         sig_a <= "01"; sig_b <= "00"; wait for 10 ns;
        assert (b_gt = '0') and (b_a_eq = '0') and (a_gt = '1') and (b_gt_sop = '0');
            report "simulation error!" severity error;
        wait for 10 ns;
        
        sig_a <= "10"; sig_b <= "00"; wait for 10 ns;
        assert (b_gt = '0') and (b_a_eq = '0') and (a_gt = '1') and (b_gt_sop = '0');
           report "simulation error!" severity error;
        wait for 10 ns;
        
         sig_a <= "00"; sig_b <= "01"; wait for 10 ns;
        assert (b_gt = '1') and (b_a_eq = '0') and (a_gt = '0') and (b_gt_sop = '1');
            report "simulation error!" severity error;
        wait for 10 ns;
        
         sig_a <= "00"; sig_b <= "10"; wait for 10 ns;
        assert (b_gt = '1') and (b_a_eq = '0') and (a_gt = '0') and (b_gt_sop = '1');
            report "simulation error!" severity error;
        wait for 10 ns;
        
        
        
        
         sig_a <= "01"; sig_b <= "01"; wait for 10 ns;
        assert (b_gt = '0') and (b_a_eq = '1') and (a_gt = '0') and (b_gt_sop = '0');
            report "simulation error!" severity error;
        wait for 10 ns;
        
         sig_a <= "01"; sig_b <= "10"; wait for 10 ns;
        assert (b_gt = '1') and (b_a_eq = '0') and (a_gt = '0') and (b_gt_sop = '1');
            report "simulation error!" severity error;
        wait for 10 ns;
           
         sig_a <= "01"; sig_b <= "11"; wait for 10 ns;
        assert (b_gt = '1') and (b_a_eq = '0') and (a_gt = '0') and (b_gt_sop = '1');
            report "simulation error!" severity error;
        wait for 10 ns;
        
        
         sig_a <= "10"; sig_b <= "01"; wait for 10 ns;
        assert (b_gt = '0') and (b_a_eq = '0') and (a_gt = '1') and (b_gt_sop = '0');
            report "simulation error!" severity error;
        wait for 10 ns;
        
        sig_a <= "10"; sig_b <= "10"; wait for 10 ns;
        assert (b_gt = '0') and (b_a_eq = '1') and (a_gt = '0') and (b_gt_sop = '0');
            report "simulation error!" severity error;
        wait for 10 ns;
        
        sig_a <= "10"; sig_b <= "11"; wait for 10 ns;
        assert (b_gt = '1') and (b_a_eq = '0') and (a_gt = '0') and (b_gt_sop = '1');
            report "simulation error!" severity error;
        wait for 10 ns;
        
         
            sig_a <= "11"; sig_b <= "01"; wait for 10 ns;
        assert (b_gt = '0') and (b_a_eq = '0') and (a_gt = '1') and (b_gt_sop = '0');
            report "simulation error!" severity error;
        wait for 10 ns;
        
        sig_a <= "11"; sig_b <= "10"; wait for 10 ns;
        assert (b_gt = '0') and (b_a_eq = '0') and (a_gt = '1') and (b_gt_sop = '0');
            report "simulation error!" severity error;
        wait for 10 ns;
        
        sig_a <= "11"; sig_b <= "11"; wait for 10 ns;
        assert (b_gt = '0') and (b_a_eq = '1') and (a_gt = '0') and (b_gt_sop = '1');
            report "simulation error!" severity error;
            
            
        wait for 10 ns;
        
        wait;
       
        report "simulation finished" severity note;
    end process;

end tb;

-- Configuration block below is required by some simulators. Usually no need to edit.

configuration cfg_tb_comparator of tb_comparator is
    for tb
    end for;
end cfg_tb_comparator;