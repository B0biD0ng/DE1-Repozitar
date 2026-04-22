-- =============================================================================
-- wave_filter.vhd
-- Digitálny dolnopriepustný filter 1. rádu (IIR) pre 8-bitový vlnový signál.
--
-- Rovnica (leaky integrator):
--     y[n] = y[n-1] + (x[n] - y[n-1]) / 2^K
--     ⇔  H(z) = α / (1 - (1-α)·z^-1)   pri α = 1/2^K
--
-- Medzná frekvencia (pre fs = 100 MHz):
--     K = 3 → Fc ≈ 2.0 MHz     (takmer bez vyhladenia)
--     K = 4 → Fc ≈ 1.0 MHz     ← ODPORÚČANÉ pre signál do 100 kHz
--     K = 5 → Fc ≈ 500 kHz
--     K = 6 → Fc ≈ 250 kHz
--     K = 8 → Fc ≈  62 kHz     (už reže vyššie harmonické – NEPOUŽÍVAŤ)
--
-- ÚČEL V PROJEKTE:
--   Zapája sa medzi wave_mux a pwm. Vyhladí skoky vo vzorkách medzi fázovými
--   krokmi → čistejšia PWM rekonštrukcia pri vyšších generovaných frekvenciách
--   (10 kHz – 100 kHz), kde PWM carrier (~390 kHz) je len pár-násobne vyšší
--   ako vzorkovacia rýchlosť.
--
-- UPOZORNENIE:
--   Hlavný dôvod, prečo všetky priebehy vyzerajú pri 5 kHz+ ako sínusoidy, je
--   on-board aktívny filter (Sallen-Key, Fc ≈ 15 kHz) pred 3.5 mm jackom.
--   Tento digitálny filter to NEOPRAVÍ – fyzikálne nedokáže doplniť
--   harmonické, ktoré odfiltruje analógový obvod na doske. Pre čistý obdĺžnik
--   pri vysokých frekvenciách použi priamy digitálny výstup JA[7:0] (parallel
--   DAC + externý RC filter s vyššou Fc) – viď README.
-- =============================================================================
library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity wave_filter is
  generic (
    -- Sila filtra: väčšie K = nižšia medzná frekvencia (pomalšia odozva)
    G_K : natural range 1 to 12 := 4
  );
  port (
    clk      : in  std_logic;                     -- 100 MHz
    rst      : in  std_logic;                     -- synchrónny reset
    data_in  : in  std_logic_vector(7 downto 0);  -- vzorka zo wave_mux (0–255)
    data_out : out std_logic_vector(7 downto 0)   -- vyhladená vzorka (0–255)
  );
end entity wave_filter;

architecture rtl of wave_filter is

  -- Akumulátor v Q8.8 s jedným bitom pre znamienko (signed 17-bit).
  -- Horných 8 bitov = celočíselná časť = výstup filtra.
  -- Spodných 8 bitov = jemné rozlíšenie, zabraňuje kumulatívnej chybe zaokrúhľovania.
  constant W : natural := 17;

  signal acc  : signed(W-1 downto 0) := (others => '0');
  signal x_q8 : signed(W-1 downto 0);
  signal diff : signed(W-1 downto 0);

begin

  -- Vstup → rozšírenie na 17-bit signed (kladné) a posun o 8 vľavo (Q8.8).
  -- Napr. data_in = 0xFF (=255) sa namapuje na 0x0FF00 (=65280 v Q8.8).
  x_q8 <= shift_left(resize(signed('0' & data_in), W), 8);

  -- Rozdiel medzi novou vzorkou a aktuálnym stavom filtra.
  diff <= x_q8 - acc;

  -- -------------------------------------------------------------------------
  -- Hlavný registrovaný proces filtra
  -- -------------------------------------------------------------------------
  p_filter : process(clk)
  begin
    if rising_edge(clk) then
      if rst = '1' then
        acc <= (others => '0');
      else
        -- acc += diff / 2^K (aritmetický posun doprava zachová znamienko)
        acc <= acc + shift_right(diff, G_K);
      end if;
    end if;
  end process p_filter;

  -- Výstup = horných 8 bitov Q8.8 akumulátora (celočíselná časť).
  data_out <= std_logic_vector(acc(15 downto 8));

end architecture rtl;
