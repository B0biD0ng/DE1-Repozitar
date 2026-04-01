library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

-- Deklarácia vstupov a výstupov podľa tabuľky z úlohy
entity uart_top is
    Port ( 
        clk          : in  STD_LOGIC;
        btnu         : in  STD_LOGIC;
        sw           : in  STD_LOGIC_VECTOR (7 downto 0);
        btnd         : in  STD_LOGIC;
        uart_rxd_out : out STD_LOGIC;
        led17_g      : out STD_LOGIC
    );
end uart_top;

architecture Behavioral of uart_top is

    component debounce is
        Port ( 
            clk       : in  STD_LOGIC;
            rst       : in  STD_LOGIC;
            btn_in    : in  STD_LOGIC;
            btn_state : out STD_LOGIC;
            btn_press : out STD_LOGIC
        );
    end component debounce;

    -- TODO: Add component declaration of `uart_tx`
    component uart_tx is
        Port ( 
            clk         : in  STD_LOGIC;
            rst         : in  STD_LOGIC;
            data        : in  STD_LOGIC_VECTOR (7 downto 0);
            tx_start    : in  STD_LOGIC;
            tx          : out STD_LOGIC;
            tx_complete : out STD_LOGIC
        );
    end component uart_tx;

    -- Internal signal(s)
    signal sig_start : std_logic;

begin

    ---------------------------------------------------------
    -- Button debouncer
    ---------------------------------------------------------
    debounce_inst : debounce
        port map (
            clk       => clk,
            rst       => btnu,       -- Synchronný reset (tlačidlo hore)
            btn_in    => btnd,       -- Vstup z tlačidla (tlačidlo dole)
            btn_press => sig_start,  -- Ošetrený impulz pre štart
            btn_state => open
        );

    ---------------------------------------------------------
    -- UART transmitter
    ---------------------------------------------------------
    -- TODO: Add component instantiation of `uart_tx`
    uart_inst : uart_tx
        port map (
            clk         => clk,           -- Hlavné hodiny
            rst         => btnu,          -- Synchronný reset (rovnaký ako pre debounce)
            data        => sw,            -- Dáta z 8 prepínačov na doske
            tx_start    => sig_start,     -- Štartovací impulz z debounce modulu
            tx          => uart_rxd_out,  -- Výstupná linka UARTu
            tx_complete => led17_g        -- LEDka indikujúca dokončenie
        );

end Behavioral;