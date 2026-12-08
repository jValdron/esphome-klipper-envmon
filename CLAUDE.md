# CLAUDE.md

Esphome Klipper Envmon: A circuit board (KiCad) and its 3D-printed enclosure (OpenSCAD).

@scad/CLAUDE.md
@pcb/CLAUDE.md

## Project notes

Replaces the ESP8266 (D1 mini) + relay module + LM2596 box on the Ender 3 S1
enclosure (`esphome/printer-envmon0.orig.yaml`). Same ESPHome name and IP so
HA / Prometheus history carries over. `esphome/esph.py` drives the ESPHome
dashboard (pull/push/validate/install/logs).

Decisions so far:
- MCU: ESP32-C3 Super Mini (on-board USB-C for flashing; avoid GPIO 2/8/9, strapping).
- Power: 24 V in (Ender accessory port, JST-XH 2) -> LM2596 module set to 12 V
  (exhaust fan) -> Mini-360 12 V -> 5 V (ESP). Both modules from the kit.
- Power budget: the Ender S1 accessory port is rated 1.5 A max at 24 V. Estimated board
  worst case ~0.9 A (exhaust 0.34 A via LM2596, Pi fans 0.1-0.2 A, LEDs ~0.3 A full white,
  ESP <0.07 A); typical 0.3-0.5 A. Check new loads against the 1.5 A limit.
- No relay: every load is DC, switched low-side by IRLB8721 TO-220, standing (100R gate, 10k pulldown,
  flyback diode across each fan).
- Exhaust fan: Hose Vary 120x38 12 V 7 W (~0.6 A), 2-wire, 5.5x2.1 barrel plug; PWM'd
  through the MOSFET, like the dimmer it shipped with. Board jack: DC-005 on the edge
  (centre = +12 V, sleeve = MOSFET drain, i.e. switched, not GND).
- Pi fans (was the relay, "mainsail0 Fan"): 2x 12 V fans in series on 24 V, MOSFET on
  the existing JST-XH 3 connector. On/off in firmware (series fans PWM poorly).
- LED bar: 24 V addressable strip (WS2811-type, 5 pixels), 24 V straight from the
  input, 3.3 V data from GPIO3 through R5 = 33R (series, protects the pin). Rev 1 had 330R:
  the bar ignored data through it (it lights full white at power-up until it gets a frame);
  bridged, it works, as from the D1 mini. 33R not yet tested on the bar.
- Fuses: radial PTCs from the kit (1 A hold max): F1 on the LM2596 branch, F2 on the
  24 V outputs (Pi fans + LEDs), splitting the ~0.8 A worst case. No reverse-polarity
  diode; the XH input is keyed.
- Flyback diodes: 1N5819.
- External DHT22 on a new JST-XH connector, external pull-up. Internal DHT dropped.
- Case: new, free-standing (not mounted to the printer).
- Pin map: GPIO0 exhaust fan PWM (Q2/J5), GPIO1 Pi fans (Q1/J2), GPIO3 LED data (J3),
  GPIO4 DHT22 (J4). All on the Super Mini's 5V/GND/3V3 row (its right row, USB up), in the
  order their parts sit, so the board routes single-sided with no jumpers.
- Board: 80x60, M3 holes 4 mm in from each corner. Front edge: J1 24V in (left corner),
  then J2 Pi fans / J3 LED / J4 DHT grouped on the right. J5 DC jack on the left edge,
  ESP USB-C on the right edge. J4 pinout is DATA / 3V3 / GND (routing order).
- Routed with Freerouting, B.Cu only (F.Cu stripped from the .dsn so it can't use it),
  plus a GND fill on B.Cu. Power nets (Power net class) 1.0 mm, signals 0.6 mm.
- LM2596 / Mini-360 / ESP sit on pin headers; only traces under them. Custom parts in
  pcb/lib/envmon.* (LM2596 43.5x21.2, holes 1.5 from corners; Mini-360 12x18, holes 0.8
  from corners; Super Mini rows 15.24; all measured).
- As built (rev 1): the DC-005 fits the generic BarrelJack_Horizontal pads but its face
  sits ~1 mm past the footprint (it overhangs the board edge by ~1 mm). The JST-XH side-entry housings end ~2 mm short of the footprint's front edge
  (plugs reach through the 3 mm of clearance + wall). Still unverified: XH housing height
  (front cut-outs assume ~7 mm).
- Enclosure: base + lid, plain box (no bosses outside the walls). Board sits on 4 base
  standoffs at its holes; lid has 4 posts down onto the board at the same holes, M3
  heat-set insert in each tip. 4x M3x12 from under the base (heads flush) clamp base,
  board and lid together, so the board is loose with the lid off. 1.25 mm board-to-wall clearance.
  Mounting: 4 floor bosses on a 70x32 rectangle (board frame (5,12)-(75,44), clear of all THT
  pads), M3 heat-set insert pressed in from inside on a 1 mm shoulder, screw from below.
  DHT22 holder for the bare AM2302 (slides in from the top, cable out the bottom, M3 ears).
- Wire colours on existing leads: black = GND, green = data, red = V+.

## Git

- Commit messages are short and imperative ("Add X", "Update X").
- Commit STLs together with the source they came from, and the regenerated `scad/pcb/` files together with the board change.
- The build tooling comes from the copier-kicad-scad template (`.copier-answers.yml`), which extends copier-scad. Fix tooling there, then run `copier update` here.
