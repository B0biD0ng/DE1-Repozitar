----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 04/01/2026 04:56:56 PM
-- Design Name: 
-- Module Name: uart_top - Behavioral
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

entity uart_top is
    Port ( clk : in STD_LOGIC;
           btnu : in STD_LOGIC;
           sw : in STD_LOGIC_VECTOR (7 downto 0);
           btnd : in STD_LOGIC;
           uart_rxd_out : out STD_LOGIC;
           led17_g : out STD_LOGIC);
end uart_top;

architecture Behavioral of uart_top is

 component debounce is
        Port ( clk       : in  STD_LOGIC;
               rst       : in  STD_LOGIC;
               btn_in    : in  STD_LOGIC;
               btn_state : out STD_LOGIC;
               btn_press : out STD_LOGIC);
    end component debounce;

    component uart_tx is

        -- TODO: Add component declaration of `uart_tx`
        
        Port (
            clk         : in  std_logic;
            rst         : in  std_logic;
            tx_start    : in  std_logic;
            data        : in  std_logic_vector(7 downto 0);
            tx          : out std_logic;
            tx_complete : out std_logic
        );

    end component uart_tx;

    -- Internal signal(s)
    signal sig_start : std_logic;
    
    
    
begin

    ------------------------------------------------------------------------
    -- Button debouncer
    ------------------------------------------------------------------------
    debounce_inst : debounce
        port map (
            clk       => clk,
            rst       => btnu,
            btn_in    => btnd,
            btn_press => sig_start,
            btn_state => open
        );

    ------------------------------------------------------------------------
    -- UART transmitter
    ------------------------------------------------------------------------
    uart_inst : uart_tx
        port map (

            -- TODO: Add component instantiation of `uart_tx`
             clk         => clk,
            rst         => btnu,
            tx_start    => sig_start,
            data        => sw (7 downto 0),
            tx          => uart_rxd_out,
            tx_complete => led17_g

        );

end Behavioral;
