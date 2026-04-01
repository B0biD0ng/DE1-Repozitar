
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity display_top is
    Port ( clk : in STD_LOGIC;
           btnu : in STD_LOGIC;
           seg : out STD_LOGIC_VECTOR (6 downto 0);
           an : out STD_LOGIC_VECTOR (7 downto 0);
      
           dp : out STD_LOGIC);
end display_top;

architecture Behavioral of display_top is

    -- Component declaration for clock enable
    component clk_en is
        generic ( G_MAX : positive );
        port (
            clk : in  std_logic;
            rst : in  std_logic;
            ce  : out std_logic
        );
    end component clk_en;
 
    -- Component declaration for binary counter
    component counter is
        generic ( G_BITS : positive );
        port (
            clk : in  std_logic;
            rst : in  std_logic;
            en  : in  std_logic;
            cnt : out std_logic_vector(G_BITS - 1 downto 0)
        );
    end component counter;

    component display_driver is

        -- TODO: Add component declaration of `display_driver`
        Port ( clk : in STD_LOGIC;
           rst : in STD_LOGIC;
           data : in STD_LOGIC_VECTOR (7 downto 0);
           seg : out STD_LOGIC_VECTOR (6 downto 0);
           anode : out STD_LOGIC_VECTOR (1 downto 0));
    end component display_driver;

    -- Internal signals
    signal sig_cnt_en  : std_logic;
    signal sig_cnt_val : std_logic_vector(7 downto 0);

begin

    ------------------------------------------------------------------------
    -- 8-bit counter
    ------------------------------------------------------------------------
    clock_1 : clk_en
        generic map ( G_MAX => 25_000_000 )  -- Adjust counter speed
        port map (
            clk => clk,
            rst => btnu,
            ce  => sig_cnt_en
        );

    counter_1 : counter
        generic map ( G_BITS => 8 )
        port map (
            clk => clk,
            rst => btnu,
            en => sig_cnt_en,
            -- TODO: Add component instantiation of `counter`
            cnt => sig_cnt_val
        );

    ------------------------------------------------------------------------
    -- 7-segment display driver
    ------------------------------------------------------------------------
    display_0 : display_driver
        port map (
            data => sig_cnt_val,
            clk => clk,
            rst => btnu,
            -- TODO: Add component instantiation of `display_driver`
            seg => seg,
            anode => an (1 downto 0)

        );

    -- Disable other digits and decimal points
    an(7 downto 2) <= b"11_1111";
    dp <= '1';

end Behavioral;
