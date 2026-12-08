# Esphome Klipper Envmon

Environmental monitor and fan controller for an Ender 3 S1 enclosure running Klipper. It replaces a hand-wired ESP8266 + relay box with a single custom board. An ESP32-C3 Super Mini runs [ESPHome](https://esphome.io/) and handles:

- a **12 V exhaust fan**, with variable speed (PWM through a MOSFET, 30–100 % or off)
- the **24 V Raspberry Pi fans**, switched by a MOSFET (it replaces the old relay)
- the **24 V addressable LED bar**
- an external **DHT22** for chamber temperature and humidity, plus the ESP's own temperature

The board runs from the printer's 24 V accessory port. Home Assistant, Prometheus and the web API (for Klipper macros) all keep working when the Pi is down.

![Board](docs/board.png)

![Enclosure](docs/enclosure.png)

## Board

The KiCad 10 project is in [`pcb/`](pcb/) ([schematic](docs/schematic.svg)). It is a single-sided 80 × 60 mm board, all copper on the bottom layer, with no jumpers. It's meant to be etched at home ([copper layer](docs/copper.svg), as seen from the component side). `make fab` plots the masks into `fab/esphome-klipper-envmon/`: etch mask, UV solder mask, silkscreen, outline, drill map and Gerbers. The PDFs are 1:1 and ready to lay printed side down on the board, so print them at actual size, without mirroring.

| Ref | Part | Notes |
|---|---|---|
| U1 | ESP32-C3 Super Mini | soldered on pin headers, USB-C out the right wall for flashing |
| U2 | LM2596 buck module | 24 V → **12.0 V** (exhaust fan, Mini-360) |
| U3 | Mini-360 buck module | 12 V → **5.0 V** (ESP) |
| Q1, Q2 | IRLB8721 | low-side switches, 100 Ω gate, 10 kΩ pull-down |
| D1, D2 | 1N5819 | flyback across each fan |
| F1, F2 | 1 A PTC (radial) | LM2596 branch / 24 V outputs |
| R5 | 33 Ω | LED data (series, protects GPIO3; 330 Ω stopped the bar reading data) |
| R6 | 10 kΩ | DHT22 pull-up |
| J1 | JST-XH 2, right angle | 24 V in: 1 +24V, 2 GND |
| J2 | JST-XH 3, right angle | Pi fans: 1 +24V, 2–3 switched return |
| J3 | JST-XH 3, right angle | LED bar: 1 +24V, 2 DATA, 3 GND |
| J4 | JST-XH 3, right angle | DHT22: 1 DATA, 2 3V3, 3 GND (not the usual order) |
| J5 | DC-005 5.5 × 2.1 jack | exhaust fan: centre +12V, sleeve = switched return (**not GND**) |

The LM2596, Mini-360 and Super Mini footprints were made from measurements of the actual modules, in [`pcb/lib/`](pcb/lib/).

**Set the LM2596 to 12.0 V and the Mini-360 to 5.0 V before you fit the ESP.**

## Firmware

[`esphome/printer-envmon0.yaml`](esphome/printer-envmon0.yaml) keeps the old device's name, IP and entity names, so its history carries over. The original ESP8266 config is in [`esphome/printer-envmon0.orig.yaml`](esphome/printer-envmon0.orig.yaml).

| GPIO | Function |
|---|---|
| 0 | exhaust fan, PWM 1 kHz (`fan: speed`, `min_power: 0.3`) |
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
| `envmon_lid` | Lid with a locating lip and vents over the buck converter and MOSFETs. Print top face down. |
| `dht22_holder` | Sleeve for a bare AM2302/DHT22 on a cable: grille window, cable strain relief, M3 ears. Print on its back. |

Hardware: 8 × M3 heat-set inserts (4.0 mm bore): 4 in the lid posts, 4 in the floor for mounting the box; 4 × M3 × 12 from under the base clamp base, board and lid.

Step by step: [docs/ASSEMBLY.md](docs/ASSEMBLY.md).

## Building

Requires [OpenSCAD](https://openscad.org/) (a recent nightly, for the manifold backend), [KiCad](https://www.kicad.org/) 10 (`kicad-cli`), `make` and `python3`.

```sh
make           # regenerate scad/pcb/ from the board and export changed parts
make check     # build all parts and evaluate the assemblies; fail on any warning
make verify    # rebuild and compare with the committed STLs and scad/pcb/ (what CI runs)
make fab       # etch / solder mask / silkscreen PDFs, drill files and Gerbers in fab/
```

Open `scad/assembly.scad` in OpenSCAD for a preview of everything put together, board included.

## License

[CC BY-NC-SA 4.0](LICENSE) © Jason Valdron
