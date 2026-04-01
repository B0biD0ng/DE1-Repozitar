library IEEE;
use IEEE.STD_LOGIC_1164.ALL;


entity uart_top is
    Port ( clk : in STD_LOGIC;
           btnu : in STD_LOGIC;
           btnd : in STD_LOGIC;
           uart_rxd_out : out STD_LOGIC;
           led17_g : out STD_LOGIC;
           seg : out STD_LOGIC_VECTOR (6 downto 0);
           an : out STD_LOGIC_VECTOR (7 downto 0);
           dp : out STD_LOGIC);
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

        -- TODO: Add component declaration of `counter`
        generic ( G_BITS : positive := 1 );  --! Default number of bits
    port (
        clk : in  std_logic;                             --! Main clock
        rst : in  std_logic;                             --! High-active synchronous reset
        en  : in  std_logic;                             --! Clock enable input
        cnt : out std_logic_vector(G_BITS - 1 downto 0)  --! Counter value
    );
    end component counter;

    component uart_tx is

        -- TODO: Add component declaration of `uart_tx`
        Port ( clk : in STD_LOGIC;
           rst : in STD_LOGIC;
           data : in STD_LOGIC_VECTOR (7 downto 0);
           tx_start : in STD_LOGIC;
           tx : out STD_LOGIC;
           tx_complete : out STD_LOGIC);

    end component uart_tx;
    
    component display_driver is

        -- TODO: Add component declaration of `uart_tx`
        Port ( clk : in STD_LOGIC;
           rst : in STD_LOGIC;
           data : in STD_LOGIC_VECTOR (7 downto 0);
           seg : out STD_LOGIC_VECTOR (6 downto 0);
           anode : out STD_LOGIC_VECTOR (1 downto 0));

    end component display_driver;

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

            -- TODO: Add component instantiation of `counter`
            clk => clk,
            rst => btnu,
            en => sig_cnt_en,
            cnt => sig_cnt_val(7 downto 0)

        );

    ------------------------------------------------------------------------
    -- UART transmitter
    ------------------------------------------------------------------------
    uart_inst : uart_tx
        port map (

            -- TODO: Add component instantiation of `uart_tx`
            clk => clk,
            rst => btnu,
            data => sig_cnt_val,
            tx_start => sig_cnt_en,
            tx => uart_rxd_out,
            tx_complete => led17_g

        );
        
     display_driver_inst : display_driver
        port map (
            clk =>clk,
            rst => btnu,
            data => sig_cnt_val,
            seg => seg(6 downto 0),
            anode => an(1 downto 0)
        );
        an (7 downto 2) <= b"11_1111";
        dp <= '1';

end Behavioral;
