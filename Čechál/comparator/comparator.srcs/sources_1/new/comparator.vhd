
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

------------------------------------------------
-- (tento zapis je pro ujasneni ze velikost je 2 
------------------------------------------------
entity comparator is
    Port ( a        : in     STD_LOGIC_VECTOR (2-1 downto 0); 
           b        : in     STD_LOGIC_VECTOR (2-1 downto 0);
           b_gt     : out    STD_LOGIC;
           b_a_eq   : out    STD_LOGIC;
           a_gt     : out    STD_LOGIC;
           b_gt_sop : out    STD_LOGIC);
end comparator;

architecture Behavioral of comparator is

begin

  ---------------------------------------------
  -- Method 1: Behavioral (recommended for design)
  ---------------------------------------------
  b_gt   <= '1' when (b > a) else '0';
  b_a_eq <= '1' when (b = a) else '0';
  a_gt   <= '1' when (b < a) else '0';
     
  b_gt_sop <= (not a(1) and  b(1))
           or (not a(0) and b(0) and b(1))
           or (not a(0) and not a(1) and b(0));         
end Behavioral;
