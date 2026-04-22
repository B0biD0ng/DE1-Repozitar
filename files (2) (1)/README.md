# DE1 Projekt – Generátor vlnových tvarov (úloha 2)
**Platforma:** Nexys A7-50T | **Jazyk:** VHDL | **Nástroj:** Vivado

---

## Štruktúra súborov

```
src/
├── clk_en.vhd          ← zdieľaný (vyžaduje debounce.vhd)
├── debounce.vhd         ← zdieľaný
├── phase_counter.vhd    ← zdieľaný (fázový akumulátor 0-255)
├── square_gen.vhd       ← [QUBBO1]     obdĺžnik – HOTOVO
├── sine_lut.vhd         ← [STUDENT 2]  sínus LUT – HOTOVO
├── sawtooth_gen.vhd     ← [STUDENT 3]  pílový – HOTOVO
├── triangle_gen.vhd     ← [STUDENT 4]  trojuholník – HOTOVO
├── wave_mux.vhd         ← zdieľaný (4-vstupný MUX)
├── wave_filter.vhd      ← zdieľaný (IIR LPF 1. rádu – anti-aliasing PWM)
├── pwm.vhd              ← zdieľaný (8-bit PWM)
├── seg7_ctrl.vhd        ← zdieľaný (7-seg ovládač)
├── control_logic.vhd    ← zdieľaný (menu logika)
└── top.vhd              ← zdieľaný (vrchná entita)

sim/
└── tb_top.vhd           ← testbench

constraints/
└── nexys_a7_50t.xdc     ← pin constraints
```

---

## Architektúra (blokový diagram)

```
CLK100 ──► phase_counter(freq_sel) ─────────► square_gen  ─────┐
                                         ├──► sine_lut         ├──► wave_mux ──► wave_filter ──► pwm ──► AUD_PWM
                                         ├──► sawtooth_gen     │   (wave_sel)   (LPF ~1 MHz)             (AUX jack)
                                         └──► triangle_gen ────┘

BTN[UDLR] ──► debounce(×4) ──► control_logic ──► freq_sel(3b), wave_sel(2b)
SW[0:2]  ────────────────────────────────────►  disp_data(64b)
                                                       │
                                                 seg7_ctrl ──► 7-seg displej
```

---

## Ovládanie

| Vstup       | Podmienka   | Funkcia                          |
|-------------|-------------|----------------------------------|
| `BTNU` ↑   | `SW(0)=1`   | Zvýšiť frekvenciu                |
| `BTND` ↓   | `SW(0)=1`   | Znížiť frekvenciu                |
| `BTNR` →   | `SW(1)=1`   | Ďalší vlnový tvar                |
| `BTNL` ←   | `SW(1)=1`   | Predchádzajúci vlnový tvar       |
| `BTNC`      | –           | Systémový reset                  |
| `SW(2)`     | –           | Povolenie AUX výstupu            |

---

## Frekvenčné predvoľby

| `freq_sel` | Frekvencia | 7-seg AN[3:0] | LED(6) Hz/kHz |
|------------|-----------|---------------|---------------|
| `000`      | 1 Hz      | `   1`        | `0` (Hz)      |
| `001`      | 2 Hz      | `   2`        | `0` (Hz)      |
| `010`      | 5 Hz      | `   5`        | `0` (Hz)      |
| `011`      | 10 Hz     | `  10`        | `0` (Hz)      |
| `100`      | 100 Hz    | ` 100`        | `0` (Hz)      |
| `101`      | 1 kHz     | `   1`        | `1` (kHz)     |
| `110`      | 10 kHz    | `  10`        | `1` (kHz)     |
| `111`      | 100 kHz   | ` 100`        | `1` (kHz)     |

---

## Vlnové tvary a displej

| `wave_sel` | Tvar        | 7-seg AN[7:4] | Súbor            |
|------------|-------------|---------------|------------------|
| `00`       | Obdĺžnik    | `SQr `        | `square_gen.vhd` |
| `01`       | Sínus       | `SIn `        | `sine_lut.vhd`   |
| `10`       | Pílový      | `SAu `        | `sawtooth_gen.vhd` |
| `11`       | Trojuholník | `trI `        | `triangle_gen.vhd` |

---

## AUX výstup – zapojenie osciloskopu

```
Nexys A7                    Osciloskop
──────────────────────────────────────
AUD_PWM (A11) ──┤ RC filter ├──► 3.5 mm jack ──► CH1
               (na doske)
AUD_SD  (D12) → HIGH (SW2=1 povolí zosilňovač)

JA[0] (C17)  ──────────────────────────────► CH2 (priamy digitálny)
```

**Poznámka:** Nexys A7 má na doske vstavaný RC filter na audio jack.
Stačí zapojiť 3.5 mm → BNC kábel na CH1 osciloskopu.

---

## Vivado – import projektu

1. `File → New Project` → vyber `Nexys A7-50T` (xc7a50tcsg324-1)
2. `Add Sources` → pridaj všetky `.vhd` zo `src/`
3. `Add Constraints` → pridaj `nexys_a7_50t.xdc`
4. `Add Simulation Sources` → pridaj `sim/tb_top.vhd`
5. Pravý klik na `top.vhd` → `Set as Top`
6. Pre simuláciu: uprav `C_MAX` v `debounce.vhd` z `200_000` na `2` (rýchlejšia sim)
7. `Run Synthesis` → `Run Implementation` → `Generate Bitstream`

---

## Ako doplniť vlastný vlnový tvar

Každý modul má **rovnaké rozhranie**:
```vhdl
port (
  phase    : in  std_logic_vector(7 downto 0);  -- fázová hodnota 0-255
  wave_out : out std_logic_vector(7 downto 0)   -- amplitúda 0-255
);
```
Uprav priamo svoj súbor (napr. `sawtooth_gen.vhd`).  
V `top.vhd` ani `wave_mux.vhd` **nič nemeniš**.
