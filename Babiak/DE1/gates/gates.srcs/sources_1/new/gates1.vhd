


library IEEE;
use IEEE.STD_LOGIC_1164.ALL;



entity gates is
    Port ( a     : in STD_LOGIC;
           b     : in STD_LOGIC;
           y_and : out STD_LOGIC;
           x_or  : out STD_LOGIC;
           z_xor : out STD_LOGIC
           );
end gates;

architecture Behavioral of gates is

begin
    y_and <= a and b;
    x_or <= a or b;
    z_xor <= a xor b;
    


end Behavioral;
