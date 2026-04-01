----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 03/25/2026 04:45:55 PM
-- Design Name: 
-- Module Name: debounce_counter_top - Behavioral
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

entity debounce_counter_top is
    Port ( clk : in STD_LOGIC;
           btnu : in STD_LOGIC;
           btnd : in STD_LOGIC;
           seg : out STD_LOGIC_VECTOR (6 downto 0);
           an : out STD_LOGIC_VECTOR (7 downto 0);
           dp : out STD_LOGIC;
           led16_b : out STD_LOGIC);
end debounce_counter_top;

architecture Behavioral of debounce_counter_top is

    -- Component declaration of `debounce`
    component debounce is
        Port ( clk       : in  STD_LOGIC;
               rst       : in  STD_LOGIC;
               btn_in    : in  STD_LOGIC;
               btn_state : out STD_LOGIC;
               btn_press : out STD_LOGIC);
    end component debounce;

    component counter is
        generic (
            G_BITS : integer := 8
        );
        Port ( 
            clk : in  STD_LOGIC;
            rst : in  STD_LOGIC;
            en  : in  STD_LOGIC;
            cnt : out STD_LOGIC_VECTOR(G_BITS - 1 downto 0)
        );
    end component counter;

    component display_driver is
        Port ( 
            clk     : in  STD_LOGIC;
            rst     : in  STD_LOGIC;
            data1_i : in  STD_LOGIC_VECTOR(3 downto 0);
            data0_i : in  STD_LOGIC_VECTOR(3 downto 0);
            seg_o   : out STD_LOGIC_VECTOR(6 downto 0);
            an_o    : out STD_LOGIC_VECTOR(1 downto 0)
        );
    end component display_driver;

    -- Internal signal(s)
    signal sig_cnt_en  : std_logic;

    -- Interný signál pre uloženie aktuálneho stavu počítadla
    signal sig_cnt_out : std_logic_vector(7 downto 0);

begin

    ------------------------------------------------------------------------
    -- Button debouncer
    ------------------------------------------------------------------------
    debounce_0 : debounce
        port map (
            clk       => clk,
            rst       => btnu,
            btn_in    => btnd,
            btn_press => sig_cnt_en,
            btn_state => led16_b
        );

    ------------------------------------------------------------------------
    -- Counter
    ------------------------------------------------------------------------
    counter_0 : counter
        generic map ( G_BITS => 8 )
        port map (
            clk => clk,
            rst => btnu,
            en  => sig_cnt_en,
            cnt => sig_cnt_out
        );

    ------------------------------------------------------------------------
    -- Display driver
    ------------------------------------------------------------------------
    display_0 : display_driver
        port map (
            clk     => clk,
            rst     => btnu,
            -- Rozdelenie 8-bitového signálu na horné a dolné 4 bity
            data1_i => sig_cnt_out(7 downto 4),
            data0_i => sig_cnt_out(3 downto 0),
            seg_o   => seg,               -- Výstup na 7 segmentov (top-level port)
            an_o    => an(1 downto 0)     -- Pripojenie na najnižšie 2 anódy (top-level port)
        );

    -- Disable other digits and decimal points
    an(7 downto 2) <= b"11_1111";
    dp             <= '1';

end Behavioral;

