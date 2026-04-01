


library IEEE;
use IEEE.STD_LOGIC_1164.ALL;



entity top_segment is
    Port ( sw : in STD_LOGIC_VECTOR (3 downto 0);
           seg : out STD_LOGIC_VECTOR (6 downto 0);
           an : out STD_LOGIC_VECTOR (7 downto 0);
           dp : out STD_LOGIC);
end top_segment;

architecture Behavioral of top_segment is

    component bin2seg is
    Port ( bin : in STD_LOGIC_VECTOR (3 downto 0);
           seg : out STD_LOGIC_VECTOR (6 downto 0));
    end component;

begin

    display : bin2seg
    port map (  bin => sw,
                seg => seg
    );

    dp <= '1';
    an <= b"1111_1110";
end Behavioral;
