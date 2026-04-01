----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 02/25/2026 04:32:14 PM
-- Design Name: 
-- Module Name: comparator - Behavioral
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

-- Uncomment the following library declaration if using
-- arithmetic functions with Signed or Unsigned values
--use IEEE.NUMERIC_STD.ALL;

-- Uncomment the following library declaration if instantiating
-- any Xilinx leaf cells in this code.
--library UNISIM;
--use UNISIM.VComponents.all;

entity comparator is
    Port ( a : in STD_LOGIC_VECTOR (2-1 downto 0);
           b : in STD_LOGIC_VECTOR (2-1 downto 0);
           b_gt: out std_logic;
           b_a_eq: out std_logic;
           a_gt: out std_logic;
           b_gt_sop: out std_logic  
           );
end comparator;

architecture Behavioral of comparator is

begin

    b_gt <= '1' when (B > A) else '0';
    b_a_eq <= '1' when (A = B) else '0';
    a_gt <= '1' when (A > B) else '0';
    
    b_gt_sop <=(not (A(1)) and B(1)) or 
               (not (A(0)) and B(0) and B(1)) or
               (not (A(0)) and not (A(1)) and B(0)); 

end Behavioral;
