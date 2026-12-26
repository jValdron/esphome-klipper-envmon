# Esphome Klipper Envmon

Environmental monitor and fan controller for an Ender 3 S1 enclosure running Klipper. It replaces a hand-wired ESP8266 + relay box with a single custom board. An ESP32-C3 Super Mini runs [ESPHome](https://esphome.io/) and handles:

- a **12 V exhaust fan**, with variable speed (filtered PWM through a MOSFET)
- the **Raspberry Pi fans** (two 12 V fans in series on 24 V), switched by a MOSFET (it replaces the old relay)
- the **24 V addressable LED bar**
- an external **DHT22** for chamber temperature and humidity, plus the ESP's own temperature

The board runs from the printer's 24 V accessory port. Home Assistant, Prometheus and the web API (for Klipper macros) all keep working when the Pi is down.

![Board](docs/esphome-klipper-envmon-3d.png)

![Enclosure](docs/enclosure.png)

## Board

The KiCad 10 project is in [`pcb/`](pcb/) ([schematic](docs/esphome-klipper-envmon-schematic.svg), [BOM](docs/esphome-klipper-envmon-bom.csv)). It is a two-sided 100 × 70 mm board for a board house: parts and tracks on the [top](docs/esphome-klipper-envmon-copper-top.svg), a GND plane on the [bottom](docs/esphome-klipper-envmon-copper-bottom.svg). `make gerber` writes `fab/esphome-klipper-envmon-gerber.zip`, ready to upload. Flat views: [top](docs/esphome-klipper-envmon-top.png), [bottom](docs/esphome-klipper-envmon-bottom.png). The renders leave out the three modules (U1–U3): they have no 3D model.

| Ref | Qty | Part | Notes |
|---|---|---|---|
| U1 | 1 | ESP32-C3 Super Mini | plugs into two 1 × 8 female headers, USB-C out the right wall for flashing |
| U2 | 1 | LM2596 buck module | 24 V → **12.0 V** (exhaust fan, Mini-360); soldered on four wires, 1–2 mm off the board |
| U3 | 1 | Mini-360 buck module | 12 V → **5.0 V** (ESP); soldered on four wires, 1–2 mm off the board |
| Q1, Q2 | 2 | IRLB8721, TO-220 | low-side switches: Pi fans, exhaust fan |
| D1, D2 | 2 | 1N5819, DO-41 | flyback across each fan (D2 is also the freewheel diode for L1) |
| L1 | 1 | 220 µH toroid, 65125 core, vertical | exhaust fan filter; 20 mm OD × 9.5 mm thick, legs 9 mm apart, wire up to 1.1 mm |
| C1 | 1 | 100 µF 35 V electrolytic, low ESR, 8 mm, 3.5 mm pitch | exhaust fan filter: with L1, turns the PWM into smooth DC |
| C2, C3, C4 | 3 | 100 nF, 0805, X7R, ≥ 16 V | decoupling: ESP 3V3, ESP 5V, DHT22 |
| F1, F2 | 2 | 1 A PTC, radial, 5 mm pitch | LM2596 branch / 24 V outputs |
| R1, R2 | 2 | 100 Ω, 0805 | MOSFET gates |
| R3, R4, R6 | 3 | 10 kΩ, 0805 | gate pull-downs (R3, R4), DHT22 pull-up (R6) |
| R5 | 1 | 33 Ω, 0805 | LED data (series, protects GPIO3; 330 Ω stopped the bar reading data) |
| J1 | 1 | JST-XH 2, right angle (S2B-XH-A) | 24 V in: 1 +24V, 2 GND |
| J2 | 1 | JST-XH 3, right angle (S3B-XH-A) | Pi fans (2× 12 V in series): 1 +24V, 2–3 switched return |
| J3 | 1 | JST-XH 3, right angle (S3B-XH-A) | LED bar: 1 +24V, 2 DATA, 3 GND |
| J4 | 1 | JST-XH 3, right angle (S3B-XH-A) | DHT22: 1 DATA, 2 3V3, 3 GND (not the usual order) |
| J5 | 1 | DC-005 5.5 × 2.1 jack | exhaust fan: centre +12V, sleeve = filtered return (**not GND**) |
| – | 2 | 1 × 8 female header, 2.54 mm, 8.5 mm tall | socket for U1 (its male headers go on the module) |
| – | 8 | stiff 0.8 mm wire, or bare header pins | 4 each for U2 and U3 |

This is rev 2, which adds the exhaust filter (L1, C1) because the fan whined on plain PWM, and moves from a home-etched 80 × 60 mm board to a two-sided one with 0805 parts and a socketed ESP. It hasn't been built yet.

The LM2596, Mini-360 and Super Mini footprints were made from measurements of the actual modules, in [`pcb/lib/`](pcb/lib/).

**Set the LM2596 to 12.0 V and the Mini-360 to 5.0 V before you fit the ESP.**

## Firmware

[`esphome/printer-envmon0.yaml`](esphome/printer-envmon0.yaml) keeps the old device's name, IP and entity names, so its history carries over. The original ESP8266 config is in [`esphome/printer-envmon0.orig.yaml`](esphome/printer-envmon0.orig.yaml).

| GPIO | Function |
|---|---|
| 0 | exhaust fan PWM (`fan: speed`): 1 kHz without the filter (`printer-envmon0.yaml`), 40 kHz with a ramped duty for rev 2 (`printer-envmon-test.yaml`) |
| 1 | Pi fans (on/off) |
| 3 | LED bar data |
| 4 | DHT22 |

[`esphome/esph.py`](esphome/esph.py) talks to the ESPHome dashboard over its websocket API (set `ESPHOME_WS`):

```sh
uv run esphome/esph.py pull|push|validate|install|logs [printer-envmon0.yaml]
```

The first flash goes over USB. After that, `install` updates it over the air.

## Parts

Printable STLs are in [`models/`](models/), generated from the OpenSCAD sources in [`scad/`](scad/). Every cut-out and standoff is taken from the board, so moving a part in KiCad and running `make` moves it in the case too.

| Part | Notes |
|---|---|
| `envmon_base` | Tray with board standoffs, cut-outs for the JST connectors (front), DC jack (left) and USB-C (right), labels and back vents. Print floor down. |
| `envmon_lid` | Lid with a locating lip, vents over the buck converters and the coil, and four internal posts for heat-set inserts. Print top face down. |
| `dht22_holder` | Sleeve for a bare AM2302/DHT22 on a cable: grille window, cable strain relief, M3 ears. Print on its back. |

Hardware: 8 × M3 heat-set inserts (4.0 mm bore): 4 in the lid posts, 4 in the floor for mounting the box; 4 × M3 × 12 from under the base clamp base, board and lid.

Step by step: [docs/ASSEMBLY.md](docs/ASSEMBLY.md).

## Building

Requires [OpenSCAD](https://openscad.org/) (a recent nightly, for the manifold backend), [KiCad](https://www.kicad.org/) 10 (`kicad-cli`), `make` and `python3`.

```sh
make           # regenerate scad/pcb/ from the board and export changed parts
make check     # build all parts and evaluate the assemblies; fail on any warning
make verify    # rebuild and compare with the committed STLs and scad/pcb/ (what CI runs)
make gerber    # fab/<board>-gerber.zip, to order the board (runs DRC first)
make assembly  # soldering checklist, fab/<board>/<board>-assembly.pdf
make docs      # schematic, renders, copper, BOM and placement drawing in docs/
```

Open `scad/assembly.scad` in OpenSCAD for a preview of everything put together, board included.

## License

[CC BY-NC-SA 4.0](LICENSE) © Jason Valdron
