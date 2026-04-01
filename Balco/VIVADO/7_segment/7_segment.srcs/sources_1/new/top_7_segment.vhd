library IEEE;
use IEEE.STD_LOGIC_1164.ALL;



entity top_7_segment is
    Port ( sw_l : in STD_LOGIC_VECTOR (3 downto 0);
           sw_r : in STD_LOGIC_VECTOR (3 downto 0);
           seg : out STD_LOGIC_VECTOR (6 downto 0);
           an : out STD_LOGIC_VECTOR (7 downto 0);
           dp : out STD_LOGIC;
           btnd : in std_logic);
           
end top_7_segment;

architecture Behavioral of top_7_segment is
    
    signal sig_tmp : std_logic_vector(3 downto 0);
    
    component bin2seg is
    Port ( bin : in  STD_LOGIC_VECTOR (3 downto 0);
           seg : out STD_LOGIC_VECTOR (6 downto 0));
    end component;
    
begin

    display : bin2seg
    port map ( bin => sw_l,
               seg => seg
    );

    dp <= '1';
    
    
    sig_tmp <= sw_l when (btnd = '1') else
               sw_r;
    -- Disable unused digits (active-low logic)
    an(7 downto 2) <= b"11_1111";

    -- Enable only one digit at a time
    an(1) <= not(btnd);  -- left digit
    an(0) <= btnd;  -- right digit           
    

end Behavioral;
