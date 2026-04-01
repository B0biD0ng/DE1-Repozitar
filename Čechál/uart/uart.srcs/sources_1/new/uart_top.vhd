----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 04/01/2026 04:41:13 PM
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

    component counter is

        generic ( G_BITS : positive := 3 );  --! Default number of bits
    port (
        clk : in  std_logic;                             --! Main clock
        rst : in  std_logic;                             --! High-active synchronous reset
        en  : in  std_logic;                             --! Clock enable input
        cnt : out std_logic_vector(G_BITS - 1 downto 0)  --! Counter value
    );

    end component counter;

    component uart_tx is

       Port ( clk : in STD_LOGIC;
           rst : in STD_LOGIC;
           data : in STD_LOGIC_VECTOR (7 downto 0);
           tx_start : in STD_LOGIC;
           tx : out STD_LOGIC;
           tx_complete : out STD_LOGIC);
    end component uart_tx;

    -- Internal signal(s)
    signal sig_cnt_en  : std_logic;
    signal sig_cnt_val : std_logic_vector(7 downto 0);

begin

    ------------------------------------------------------------------------
    -- Button debouncer
    ------------------------------------------------------------------------
    debounce_inst : debounce
        port map (
            clk       => clk,
            rst       => btnu,
            btn_in    => btnd,
            btn_press => sig_cnt_en,
            btn_state => open
        );

    ------------------------------------------------------------------------
    -- Binary counter
    ------------------------------------------------------------------------
    counter_inst : counter
        generic map ( G_BITS => 8 )
        port map (
            clk      => clk,
            rst      => btnu,
            en       => sig_cnt_en,
            cnt      => sig_cnt_val    
        );

    ------------------------------------------------------------------------
    -- UART transmitter
    ------------------------------------------------------------------------
    uart_inst : uart_tx
        port map (
            clk         => clk,
            rst         => btnu,
            data        => sig_cnt_val,
            tx_start    => sig_cnt_en,
            tx          => uart_rxd_out,
            tx_complete => led17_g
            

        );

end Behavioral;
