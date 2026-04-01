-- Testbench automatically generated online
-- at https://vhdl.lapinoo.net
-- Generation date : Wed, 04 Mar 2026 15:32:57 GMT
-- Request id : cfwk-fed377c2-69a850a9254d2

library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity tb_bit2seg is
end tb_bit2seg;

architecture tb of tb_bit2seg is

    component bit2seg
        port (bin : in std_logic_vector (3 downto 0);
              seg : out std_logic_vector (6 downto 0));
    end component;

    signal bin : std_logic_vector (3 downto 0);
    signal seg : std_logic_vector (6 downto 0);

begin

    dut : bit2seg
    port map (bin => bin,
              seg => seg);

    p_stimulus : process is
    begin
    
    for i in 0 to 15 loop
        -- ***EDIT*** Adapt initialization as needed
        bin <= std_logic_vector(to_unsigned(i, 4));
        wait for 10 ns;

        -- ***EDIT*** Add stimuli here
        end loop;
        wait;
    end process p_stimulus;

end tb;

-- Configuration block below is required by some simulators. Usually no need to edit.

configuration cfg_tb_bit2seg of tb_bit2seg is
    for tb
    end for;
end cfg_tb_bit2seg;