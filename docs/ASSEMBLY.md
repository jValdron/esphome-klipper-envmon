# Assembly

What you need besides the board and the printed parts (`envmon_base`, `envmon_lid`, `dht22_holder`):

- the parts in the [README's table](../README.md#board)
- 8 × M3 heat-set inserts (4.0 mm bore, ~5.7 mm long): 4 in the lid posts, 4 in the base floor
- 4 × M3 × 12 button or socket head (lid screws, from under the base)
- screws or zip ties for mounting the box and the DHT22 holder
- JST-XH crimp housings: 1 × 2-pin, 3 × 3-pin; heat-shrink

> [!WARNING]
> **Set both bucks before soldering them down (step 1), and do not plug in the ESP32-C3 until step 3.** Out of the box the LM2596 and Mini-360 can put out anything up to their input voltage, and 12 or 24 V on the ESP's 5V pin kills it at once.

## 1. Set the bucks

On the bench, with clip leads and nothing on their outputs:

1. U2 (LM2596): 24 V on IN+ / IN−, turn its pot until OUT+ / OUT− reads **12.0 V**.
2. U3 (Mini-360): feed it that 12 V, adjust it to **5.0 V**.

## 2. Solder the board

<img src="esphome-klipper-envmon-placement.svg" alt="Component placement" width="100%">

<!-- Regenerate: make docs -->

`make assembly` prints the same order as a checklist to keep on the bench.

Component side, front edge (connectors) at the bottom. Square pads mark pin 1: the diodes' cathode (band), the MOSFETs' gate, pin 1 of each connector, the ESP's 5V pin.

Lowest parts first, so the board sits flat on the bench:

1. **0805 parts** (all on the top): R1, R2 = 100 Ω (gates), R3, R4 = 10 kΩ (gate pull-downs), R5 = 33 Ω (LED data; not 330 Ω: the bar ignores data through it), R6 = 10 kΩ (DHT pull-up), C2, C3, C4 = 100 nF. The capacitors aren't marked: take them from the kit one value at a time.
2. **Diodes** D1, D2 (1N5819): the band goes to the square pad (the **+V** side), not the one marked A. Backwards, they short the fan supply when the MOSFET turns on.
3. **PTCs** F1, F2.
4. **MOSFETs** Q1 (Pi fans), Q2 (exhaust), standing, metal tab toward the **front** of the board (the double line on the outline; rev 1 had it toward the back), so the square pad is the gate. Keep them low enough to clear the lid (23 mm).
5. **Exhaust filter**: C1 (100 µF), **+ (long lead) to the square pad**, stripe away from it; L1 (220 µH ring), standing on edge, one leg on each side, either way round. Push it right down: it is ~20 mm tall and the lid leaves 23 mm.
6. **Connectors**: J1–J4 (JST-XH right angle, opening to the front edge), J5 (DC jack, on the left edge). Push them hard against the board so they line up with the case cut-outs.
7. **ESP socket**: two 1 × 8 **female** headers for U1. Solder the ESP's male headers to the ESP itself, use it as a jig to keep the female ones square while tacking them, then take it out again: **no ESP on the board yet.**
8. **Buck modules** U2, U3 (already set): solder four stiff wires (0.8 mm, or header pins with the plastic pulled off) into the board, slide the module down over them, solder on top and trim. Check IN / OUT against the silkscreen first. Leave a **1–2 mm gap** (a scrap of 1.6 mm board makes a spacer): the LM2596's pot pins can stick out underneath, and it runs the warmest.

Before applying power, check with a meter: no short between +24 V and GND, +12 V and GND, +5 V and GND.

## 3. First power-up

**No ESP in its socket yet.**

1. Feed 24 V into J1 (pin 1 = +24 V). Check 12.0 V at J5's centre against GND, and **5.0 V** at the ESP socket's 5V pin.
2. Only now: unplug, plug in U1 (ESP32-C3, USB-C toward the right edge), power up again: the ESP's LED comes on, its 3V3 pin reads ~3.3 V.

## 4. Flash

Copy the API key in (see the comment at the top of [`printer-envmon0.yaml`](../esphome/printer-envmon0.yaml)), then flash over USB the first time. Unplug the 24 V while the USB is connected: both feed the ESP's 5V pin. After that, `uv run esphome/esph.py install` updates it over Wi-Fi.

Check in the logs that it joins the network on its old IP, then test each output with nothing plugged in yet, then one load at a time.

> [!WARNING]
> The exhaust output has an LC filter (L1, C1). Run its PWM at about 40 kHz and ramp the duty over ~0.5 s; a sudden 0 → 100 % step surges into C1 and can brown out the ESP. `printer-envmon-test.yaml` does this; `printer-envmon0.yaml` still has the rev 1 settings (1 kHz, stepped kick-start), so don't flash it to this board until they are copied over.

## 5. Wire the leads

Colours on the existing leads: black = GND, red = V+, green = data.

| Connector | Pin 1 | Pin 2 | Pin 3 |
|---|---|---|---|
| J1 24V IN | +24 V (red) | GND (black) | |
| J2 PI FAN | +24 V | fan return | fan return (2 and 3 are joined) |
| J3 LED | +24 V (red) | DATA (green) | GND (black) |
| J4 DHT | DATA | 3V3 | GND |
| J5 FAN 12V | centre: +12 V | sleeve: filtered fan return, **not GND** | |

- **Pi fans**: the two 12 V fans in series: + of fan A to pin 1, − of fan A to + of fan B, − of fan B to pin 2.
- **DHT22 / AM2302**: its pins (grille facing you, left to right) are VCC, DATA, NC, GND. J4 isn't in that order: crimp DATA to pin 1, VCC to pin 2, GND to pin 3. Cut NC. Heat-shrink each joint.
- **Exhaust fan**: its 5.5 × 2.1 plug goes straight into J5. The sleeve is the filtered return, not GND, so never tie it to the case or to another GND.
- Total load on the printer's accessory port must stay under 1.5 A at 24 V (budget in the [notes](../CLAUDE.md)).

## 6. Enclosure

1. **Inserts in the base**: press the 4 floor inserts into the bosses from the inside, until they sit on the shoulder. (These are for mounting the box; skip if it just sits on a shelf.)
2. **Inserts in the lid**: one in the tip of each of the 4 posts.
3. Drop the board into the base, connectors into the front cut-outs, DC jack into the left one, USB-C into the right one. It sits on the 4 standoffs.
4. Put the lid on (the lip locates it), turn the box over, and drive the 4 M3 × 12 up through the base, the board's holes and into the lid's inserts. Snug, not tight: they clamp the board too.
5. Mount the box with screws from below into the floor inserts (M3, length = shelf thickness + ~5 mm).

## 7. DHT22 holder

1. Feed the cable up through the hole in the bottom of the holder **before** soldering it to the sensor.
2. Solder, heat-shrink, slide the sensor in from the top, grille to the window. The joints sit in the chamber below.
3. Zip tie through the slot at the back of the chamber, around the cable, for strain relief.
4. Mount it with the two M3 ears (or zip ties) inside the enclosure, away from the hotend and the exhaust fan's air path.
