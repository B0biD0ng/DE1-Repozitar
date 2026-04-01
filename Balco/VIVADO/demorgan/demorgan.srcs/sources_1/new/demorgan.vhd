
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;



entity demorgan is

    Port( a, b, c              : in  std_logic;
          f_org, f_nand, f_nor : out std_logic); 

end demorgan;

architecture Behavioral of demorgan is

begin 
        f_org  <= (a and not(b))or(not(b and c));
        f_nand <= (b nand c);
        f_nor  <= ((b nor b) nor (c nor c))nor((b nor b) nor (c nor c));

end Behavioral;
