-- =============================================================================
-- control_logic.vhd
-- Riadiaca logika – správa menu cez tlačidlá a prepínače
--
-- OVLÁDANIE:
--   SW(0) = '1'  →  BTNU zvyšuje frekvenciu, BTND znižuje frekvenciu
--   SW(1) = '1'  →  BTNR prepína na ďalší tvar, BTNL na predchádzajúci
--   SW(2)        →  povolenie AUX výstupu (rieši top.vhd)
--
-- DISPLAY (8-miestny 7-seg):
--   AN[7:4] = názov tvaru (SQr, SIn, SAu, trI)
--   AN[3:0] = frekvencia v Hz / kHz
--
-- Segmentový bajt formát: bit[7]=DP, bit[6:0]={CG,CF,CE,CD,CC,CB,CA} aktívne LOW
-- =============================================================================
library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity control_logic is
  port (
    clk       : in  std_logic;
    rst       : in  std_logic;
    -- Jednocyklové pulzy z debounce (btn_press)
    btn_u     : in  std_logic;                    -- BTNU
    btn_d     : in  std_logic;                    -- BTND
    btn_l     : in  std_logic;                    -- BTNL
    btn_r     : in  std_logic;                    -- BTNR
    -- Prepínače
    sw_freq   : in  std_logic;                    -- SW(0): režim zmeny frekvencie
    sw_wave   : in  std_logic;                    -- SW(1): režim zmeny tvaru
    -- Výstupy pre generátory
    freq_sel  : out std_logic_vector(2 downto 0);
    wave_sel  : out std_logic_vector(1 downto 0);
    khz_ind   : out std_logic;                    -- '1' keď freq ≥ 1 kHz
    -- 64-bit dáta pre 7-seg displej
    disp_data : out std_logic_vector(63 downto 0)
  );
end entity control_logic;

architecture rtl of control_logic is

  signal freq_reg : unsigned(2 downto 0) := "000";
  signal wave_reg : unsigned(1 downto 0) := "00";

  -- =========================================================================
  -- Segmentové konštanty (bit[7]=DP, bit[6:0]={CG,CF,CE,CD,CC,CB,CA} active LOW)
  -- Segment zapnutý = '0', vypnutý = '1'
  -- =========================================================================
  constant D_0     : std_logic_vector(7 downto 0) := x"40";  -- "1000000" → 0
  constant D_1     : std_logic_vector(7 downto 0) := x"79";  -- "1111001" → 1
  constant D_2     : std_logic_vector(7 downto 0) := x"24";  -- "0100100" → 2
  constant D_5     : std_logic_vector(7 downto 0) := x"12";  -- "0010010" → 5 / S
  constant D_S     : std_logic_vector(7 downto 0) := x"12";  -- rovnaké ako D_5
  constant D_A     : std_logic_vector(7 downto 0) := x"08";  -- "0001000" → A
  constant D_r     : std_logic_vector(7 downto 0) := x"2F";  -- "0101111" → malé r
  constant D_n     : std_logic_vector(7 downto 0) := x"2B";  -- "0101011" → malé n
  constant D_u     : std_logic_vector(7 downto 0) := x"63";  -- "1100011" → malé u
  constant D_t     : std_logic_vector(7 downto 0) := x"07";  -- "0000111" → t
  constant D_I     : std_logic_vector(7 downto 0) := x"79";  -- "1111001" → I (= 1)
  constant D_BLK   : std_logic_vector(7 downto 0) := x"7F";  -- "1111111" → prázdno

  -- =========================================================================
  -- LUT názvov vlnových tvarov pre AN[7:4]  (4 bajty = 32 bitov)
  --   disp_data[63:32] = AN7..AN4 = {AN7, AN6, AN5, AN4}
  -- =========================================================================
  type wave_name_t is array(0 to 3) of std_logic_vector(31 downto 0);
  constant WAVE_NAMES : wave_name_t := (
    0 => D_S & D_0  & D_r   & D_BLK,  -- "SQr " – Obdĺžnik  (Square)
    1 => D_S & D_I  & D_n   & D_BLK,  -- "SIn " – Sínus
    2 => D_S & D_A  & D_u   & D_BLK,  -- "SAu " – Pílový    (Sawtooth)
    3 => D_t & D_r  & D_I   & D_BLK   -- "trI " – Trojuholník (Triangle)
  );

  -- =========================================================================
  -- LUT hodnôt frekvencie pre AN[3:0]  (4 bajty = 32 bitov)
  --   disp_data[31:0] = AN3..AN0 = {AN3, AN2, AN1, AN0}
  -- =========================================================================
  type freq_disp_t is array(0 to 7) of std_logic_vector(31 downto 0);
  constant FREQ_DISP : freq_disp_t := (
    0 => D_BLK & D_BLK & D_BLK & D_1,  -- "   1"  (1 Hz)
    1 => D_BLK & D_BLK & D_BLK & D_2,  -- "   2"  (2 Hz)
    2 => D_BLK & D_BLK & D_BLK & D_5,  -- "   5"  (5 Hz)
    3 => D_BLK & D_BLK & D_1   & D_0,  -- "  10"  (10 Hz)
    4 => D_BLK & D_1   & D_0   & D_0,  -- " 100"  (100 Hz)
    5 => D_BLK & D_BLK & D_BLK & D_1,  -- "   1"  (1 kHz)
    6 => D_BLK & D_BLK & D_1   & D_0,  -- "  10"  (10 kHz)
    7 => D_BLK & D_1   & D_0   & D_0   -- " 100"  (100 kHz)
  );

begin

  -- =========================================================================
  -- Registre frekvencie a tvaru – aktualizácia pri stlačení tlačidla
  -- =========================================================================
  p_ctrl : process(clk)
  begin
    if rising_edge(clk) then
      if rst = '1' then
        freq_reg <= "000";
        wave_reg <= "00";
      else
        -- --- Zmena frekvencie (SW0 musí byť HIGH) ---
        if sw_freq = '1' then
          if btn_u = '1' then
            if freq_reg = "111" then
              freq_reg <= "000";   -- wrap na začiatok
            else
              freq_reg <= freq_reg + 1;
            end if;
          elsif btn_d = '1' then
            if freq_reg = "000" then
              freq_reg <= "111";   -- wrap na koniec
            else
              freq_reg <= freq_reg - 1;
            end if;
          end if;
        end if;

        -- --- Zmena vlnového tvaru (SW1 musí byť HIGH) ---
        if sw_wave = '1' then
          if btn_r = '1' then
            wave_reg <= wave_reg + 1;  -- automatický wrap: "11"→"00"
          elsif btn_l = '1' then
            wave_reg <= wave_reg - 1;
          end if;
        end if;
      end if;
    end if;
  end process p_ctrl;

  -- =========================================================================
  -- Výstupy
  -- =========================================================================
  freq_sel <= std_logic_vector(freq_reg);
  wave_sel <= std_logic_vector(wave_reg);
  khz_ind  <= '1' when freq_reg >= 5 else '0';

  -- Kombinovanie názvov a frekvencie do 64-bit dát pre displej:
  --   [63:32] = AN7..AN4 = názov vlnového tvaru
  --   [31:0]  = AN3..AN0 = hodnota frekvencie
  disp_data <= WAVE_NAMES(to_integer(wave_reg)) &
               FREQ_DISP(to_integer(freq_reg));

end architecture rtl;
