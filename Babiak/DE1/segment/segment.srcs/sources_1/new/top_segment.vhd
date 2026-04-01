----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 03/04/2026 05:05:32 PM
-- Design Name: 
-- Module Name: top_segment - Behavioral
-- Project Name: 
-- Target Devices: 
-- Tool Versions: 
-- Description: 
-- 
-- Dependencies: 
-- 
-- Revision:
-- Revision 0.01 - File Created
-- Additional Comments:
-- 
----------------------------------------------------------------------------------


library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity top_segment is
    Port ( sw : in STD_LOGIC_VECTOR (3 downto 0);
           seg : out STD_LOGIC_VECTOR (6 downto 0);
           an : out STD_LOGIC_VECTOR (7 downto 0);
           dp : out STD_LOGIC);
end top_segment;

architecture behavioral of top_segment is

    -- Declare component `bin2seg`
    component bit2seg is
        port (
            bin : in  std_logic_vector(3 downto 0);
            seg : out std_logic_vector(6 downto 0)
        );
    end component;

begin

    -- Instantiate decoder
    display : bit2seg
        port map (
            bin => sw,
            seg => seg
        );

    -- Turn off decimal point (inactive = '1')
    dp <= '1';

    -- Enable only the rightmost digit (AN0 active-low)
    an <= b"111_1110";

end architecture behavioral;
