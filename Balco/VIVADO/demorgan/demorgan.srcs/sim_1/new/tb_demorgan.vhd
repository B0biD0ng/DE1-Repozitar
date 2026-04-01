library ieee;
use ieee.std_logic_1164.all;

entity tb_demorgan is
end tb_demorgan;

architecture tb of tb_demorgan is

    component demorgan
        port (a      : in std_logic;
              b      : in std_logic;
              c      : in std_logic;
              f_org  : out std_logic;
              f_nand : out std_logic;
              f_nor  : out std_logic);
    end component;

    signal a      : std_logic;
    signal b      : std_logic;
    signal c      : std_logic;
    signal f_org  : std_logic;
    signal f_nand : std_logic;
    signal f_nor  : std_logic;

begin

    dut : demorgan
    port map (a      => a,
              b      => b,
              c      => c,
              f_org  => f_org,
              f_nand => f_nand,
              f_nor  => f_nor);

    stimuli : process
    begin
        -- ***EDIT*** Adapt initialization as needed
        a <= '0';
        b <= '0';
        c <= '0';
        
        wait for 100 ns;
         a <= '1';
        b <= '0';
        c <= '0';
        
        wait for 100 ns;
         a <= '0';
        b <= '1';
        c <= '0';
        
        wait for 100 ns;
        a <= '1';
        b <= '1';
        c <= '0';
        
        wait for 100 ns;
         a <= '0';
        b <= '0';
        c <= '1';
        
        wait for 100 ns;
         a <= '1';
        b <= '0';
        c <= '1';
        
        wait for 100 ns;
         a <= '0';
        b <= '1';
        c <= '1';
        
        wait for 100 ns;
         a <= '1';
        b <= '1';
        c <= '1';
        
        wait for 100 ns;
        -- ***EDIT*** Add stimuli here

        wait;
    end process;

end tb;

-- Configuration block below is required by some simulators. Usually no need to edit.

configuration cfg_tb_demorgan of tb_demorgan is
    for tb
    end for;
end cfg_tb_demorgan;