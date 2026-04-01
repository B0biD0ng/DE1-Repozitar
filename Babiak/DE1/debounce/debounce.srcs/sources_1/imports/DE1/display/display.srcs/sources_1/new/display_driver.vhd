----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 03/18/2026 04:20:25 PM
-- Design Name: 
-- Module Name: display_driver - Behavioral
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

entity display_driver is
    Port ( clk   : in STD_LOGIC;
           rst   : in STD_LOGIC;
           data  : in STD_LOGIC_VECTOR (7 downto 0);
           seg   : out STD_LOGIC_VECTOR (6 downto 0);
           anode : out STD_LOGIC_VECTOR (1 downto 0));
end display_driver;

architecture Behavioral of display_driver is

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
 
    -- Component declaration pre 7-segmentový dekodér
    component bit2seg is
        Port (
            hex_i : in  STD_LOGIC_VECTOR (3 downto 0);
            seg_o : out STD_LOGIC_VECTOR (6 downto 0)
        );
    end component bit2seg;
 
    -- Internal signals
    signal sig_en    : std_logic;
    signal sig_digit : std_logic_vector(0 downto 0); -- 1-bitový vektor z počítadla
    signal sig_bit   : std_logic_vector(3 downto 0); -- Aktuálny 4-bitový znak na zobrazenie

begin

    ------------------------------------------------------------------------
    -- Clock enable
    ------------------------------------------------------------------------
    clock_0 : clk_en
        generic map ( G_MAX => 8 )  -- Adjust for flicker-free multiplexing
        port map (                  -- For simulation: 8
            clk => clk,             -- For implementation: 8_000_000
            rst => rst,
            ce  => sig_en
        );

    ------------------------------------------------------------------------
    -- 1-bit Counter
    ------------------------------------------------------------------------
    counter_0 : counter
        generic map ( G_BITS => 1 )
        port map (
            clk => clk,
            rst => rst,
            en  => sig_en,
            cnt => sig_digit
        );

    ------------------------------------------------------------------------
    -- Digit select (Multiplexor dát)
    ------------------------------------------------------------------------
    -- Ak je sig_digit "0", zobrazíme spodné 4 bity, inak horné 4 bity
    sig_bit <= data(3 downto 0) when sig_digit = "0" else
               data(7 downto 4);

    ------------------------------------------------------------------------
    -- 7-segment decoder
    ------------------------------------------------------------------------
    decoder_0 : bit2seg
        port map (
            hex_i => sig_bit,
            seg_o => seg
        );

    ------------------------------------------------------------------------
    -- Anode select process
    ------------------------------------------------------------------------
    p_anode_select : process (sig_digit) is
    begin
        case sig_digit is
            when "0" =>
                anode <= "10";  -- Zapne prvý displej (predpoklad aktívnej log. nuly '0')
            when "1" =>
                anode <= "01";  -- Zapne druhý displej
            when others =>
                anode <= "11";  -- Vypne oba
        end case;
    end process;

end Behavioral;