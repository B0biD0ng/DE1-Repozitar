-- =============================================================================
-- phase_counter.vhd
-- 8-bitový fázový akumulátor – beží od 0 do 255 nepretržite.
-- Rýchlosť (frekvencia výstupného signálu) závisí od freq_sel.
--
-- Výpočet deliča: div = 100_000_000 / (výstupná_freq * 256)
--
-- freq_sel | Frekvencia | Delič
-- ---------+------------+--------
--   "000"  |     1 Hz   | 390 625
--   "001"  |     2 Hz   | 195 312
--   "010"  |     5 Hz   |  78 125
--   "011"  |    10 Hz   |  39 063
--   "100"  |   100 Hz   |   3 906
--   "101"  |    1 kHz   |     390
--   "110"  |   10 kHz   |      39
--   "111"  |  100 kHz   |       4
-- =============================================================================
library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity phase_counter is
  port (
    clk      : in  std_logic;                    -- 100 MHz
    rst      : in  std_logic;                    -- synchrónny reset
    freq_sel : in  std_logic_vector(2 downto 0); -- výber frekvencie
    phase    : out std_logic_vector(7 downto 0)  -- 0–255 fázový výstup
  );
end entity phase_counter;

architecture rtl of phase_counter is

  -- LUT deliacich hodnôt pre každú frekvenciu
  type period_lut_t is array(0 to 7) of positive;
  constant PERIOD_LUT : period_lut_t := (
    390_625,  -- "000" →    1 Hz
    195_312,  -- "001" →    2 Hz
     78_125,  -- "010" →    5 Hz
     39_063,  -- "011" →   10 Hz
      3_906,  -- "100" →  100 Hz
        390,  -- "101" →   1 kHz
         39,  -- "110" →  10 kHz
          4   -- "111" → 100 kHz  (100M / 100k / 256 = 3.9 ≈ 4)
  );

  signal period   : positive range 1 to 390_625;
  signal div_cnt  : unsigned(18 downto 0) := (others => '0'); -- max 390625 < 2^19
  signal ph_cnt   : unsigned(7 downto 0)  := (others => '0');
  signal phase_ce : std_logic;

begin

  period <= PERIOD_LUT(to_integer(unsigned(freq_sel)));

  -- -----------------------------------------------------------------------
  -- Variabilný delič hodín
  -- -----------------------------------------------------------------------
  p_div : process(clk)
  begin
    if rising_edge(clk) then
      if rst = '1' then
        div_cnt  <= (others => '0');
        phase_ce <= '0';
      else
        phase_ce <= '0';
        if div_cnt >= to_unsigned(period - 1, 19) then
          div_cnt  <= (others => '0');
          phase_ce <= '1';
        else
          div_cnt <= div_cnt + 1;
        end if;
      end if;
    end if;
  end process p_div;

  -- -----------------------------------------------------------------------
  -- 8-bit fázový čítač (wraps 255 → 0)
  -- -----------------------------------------------------------------------
  p_phase : process(clk)
  begin
    if rising_edge(clk) then
      if rst = '1' then
        ph_cnt <= (others => '0');
      elsif phase_ce = '1' then
        ph_cnt <= ph_cnt + 1;  -- automatický wrap-around
      end if;
    end if;
  end process p_phase;

  phase <= std_logic_vector(ph_cnt);

end architecture rtl;
