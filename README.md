# Exit Dashboard Case: Guition 5" ESP32-S3 Display

[![OpenSCAD](https://img.shields.io/badge/made%20with-OpenSCAD-f9d72c?logo=openscad&logoColor=black)](https://openscad.org/)
[![lint](https://github.com/romkey/exit-dashboard-guition-5in/actions/workflows/lint.yml/badge.svg)](https://github.com/romkey/exit-dashboard-guition-5in/actions/workflows/lint.yml)
[![build](https://github.com/romkey/exit-dashboard-guition-5in/actions/workflows/build.yml/badge.svg)](https://github.com/romkey/exit-dashboard-guition-5in/actions/workflows/build.yml)
[![License: MIT](https://img.shields.io/badge/license-MIT-blue.svg)](LICENSE)

A retro, streamline-moderne, wall-mounted case for the hackerspace exit dashboard. It holds:

- a **Guition JC8048W550** 5" 800×480 capacitive touch display (ESP32-S3, 8 MB PSRAM, 16 MB flash), hung in **portrait**
- an LED bar mounted above the screen behind a clear lens: either the **[exit-poll LED bar](https://github.com/romkey/pdxhackerspace-exit-poll/tree/main/pcb/ledbar)** (110 × 10 mm, 8 × WS2812B) or, in the slim variant, the **[lightr 10×54 bar](https://github.com/romkey/lightr/tree/main/hw/10x54%20-%209%20-%202020)** (54 × 10 mm, 9 × WS2812B-2020)

It has raised racing stripes that wrap around the sides, side grills and front grills that serve no purpose, and a tail fin. There are also narrow and slim versions without the front grills (see [Variants](#variants)).

| Front | Exploded | Inside the tub | Back |
|---|---|---|---|
| ![iso](images/iso.png) | ![exploded](images/exploded.png) | ![tub](images/tub_inside.png) | ![back](images/back.png) |

## Variants

| | Standard | Narrow | Slim |
|---|---|---|---|
| | ![standard](images/iso.png) | ![narrow](images/narrow_iso.png) | ![slim](images/slim_iso.png) |
| LED bar | exit-poll, 110 mm | exit-poll, 110 mm | lightr 10×54, 54 mm |
| Size (W × H × D) | 148 × 192 × 33 mm | 120 × 192 × 33 mm | 115 × 192 × 33 mm |
| Front grills beside the screen | yes | no | no |
| Lens | centered on the case and the LEDs | centered on the LEDs, 10 mm right of center (the board is centered) | centered on the case and the LEDs |
| Room beside the display | 31 mm a side | 17 mm a side | 14 mm a side |
| Files | `stl/`, `3mf/` | `stl/narrow/`, `3mf/narrow/` | `stl/slim/`, `3mf/slim/` |

Set `variant` in the Customizer to switch.

- **Standard and narrow:** the 110 mm exit-poll bar sets the minimum width. In the narrow case it clears each inner wall by 2 mm.
- **Slim:** the short lightr bar leaves the display as the widest part. The width is the display plus `slim_side_room` (14 mm) on each side. The display's UART port is on a long edge, so that's room for its plug, coming straight out of the edge, and for small flexible wires to turn and run back behind the display. Raise `slim_side_room` if your plug needs more.

Every variant leaves 17 mm behind the display for cables. A notch in the LED chamber wall, directly below the LED bar's input connector, lets the cable through. If the UART port is on one of the display's short edges, mount the display with that edge at the bottom: there's about 30 mm there, but only 0.5 mm at the top.

**Slim cable path:** the lightr bar's input, J1, is a side-entry JST-PH on the LED face. Its opening points down at the display. The plug's wires go straight down through the notch, which is 12 mm wide and open from the board face to the rim, then back into the cavity behind the display. J2, on the back of the board, is the chain output and isn't used. Don't set `led_flip` for this bar: rotating it turns both connector openings upward.

## Holding the display

The display screws down onto four posts in the tub, and the tub's guides locate it:

- **Corner guides** at the four corners locate it side to side and up and down, and the LED chamber wall is the top stop. Each leg is only 7 mm long (`guide_leg`), so the long edges are clear between the corners for the UART plug and its wires.
- **Crush ribs** on every guide face reach 0.15 mm (`crush`) into the display's outline, so the edges are gripped with no play. If it's too tight to press in, lower `crush`. If it rattles, raise it.
- **Four screw posts** sit under the display PCB's mounting holes (`disp_holes`, measured from the module's center). Four M3 screws through the PCB hold it down, so it can't bounce around even if the fit isn't perfectly snug. The post tops set where the glass sits: with `post_preload` at 0 it touches the bezel. A negative value leaves a gap in front of the glass, and the screws still hold it.

| Standard tub | Narrow tub | Slim tub |
|---|---|---|
| ![](images/tub_inside.png) | ![](images/narrow_tub_inside.png) | ![](images/slim_tub_inside.png) |

## Parts

All parts are generated from [`case.scad`](case.scad). There are two printed pieces, and each one is multi-color:

| Piece | Print orientation | Main color | Accent color | Transparent |
|---|---|---|---|---|
| tub | back face down | shell | side stripes, fin | |
| bezel | face up | bezel | stripes, lens rim | lens |

Each piece comes in two forms. Both work in any slicer:

| File | What it is |
|---|---|
| [`3mf/tub.3mf`](3mf), [`3mf/bezel.3mf`](3mf) | the whole piece: one object with one part per color |
| [`stl/`](stl)`<piece>.stl`, `<piece>_trim.stl`, `lens.stl` | one STL per color, all in the same coordinate frame |

The narrow and slim variants' files have the same names, in `3mf/narrow/`, `stl/narrow/`, `3mf/slim/` and `stl/slim/`.

**Loading:**

- **3MF (any slicer):** open `bezel.3mf` or `tub.3mf`. It loads as one object, with parts named after their colors (`bezel`, `bezel_trim`, `lens`). Assign a filament to each part.
- **STLs:** select a piece's STLs and drag them in together. When the slicer asks whether to load them as one object with multiple parts, choose **Yes**. If you choose No, the colors load as separate objects. The trim then looks like it's floating, and Bambu Studio warns about a "floating cantilever".

For a single-color printer, print `tub.stl` and `bezel.stl` and skip the trim. The lens slot is then left open, so print `lens.stl` on its own and glue it in.

Neither piece needs supports, so leave support generation off. Every overhang is 45° or steeper, including the crush ribs, keyhole pockets and grill slots, and nothing starts in midair.

## Hardware

- 4 × M3 × 8 countersunk screws: bezel to tub (2.5 mm pilot holes for self-tapping; set `bezel_pilot_d = 4.0` for heat-set inserts)
- 4 × M3 × 8 screws: display PCB to its posts (2.5 mm pilot holes, 8 mm deep, for self-tapping; set `disp_pilot_d = 4.0` for heat-set inserts)
- 2 × M2 × 6 screws: LED bar to its standoffs (1.7 mm pilot; set `led_pilot_d = 3.2` for inserts). Both LED bars have M2 holes.
- 2 wall screws for the keyholes, 90 mm apart: heads under 8.5 mm wide and at most 3 mm thick, with about 2 mm of shank showing under the head
- 1 zip tie for USB cable strain relief

## Assembly

1. Screw the LED bar, LEDs facing forward, onto the two standoffs in the top chamber. Its PCB sits at about the middle of the case's depth, about 12 mm behind the lens, which gives the light room to diffuse. The chamber is walled off, so LED light doesn't leak into the grills.
2. Run the LED bar cable through the notch in the chamber wall below its JST connector (there's a mirrored notch on the other side, for when the bar is flipped) to the display's UART port.
3. Plug in the USB-C cable, lay it down through the cavity behind the display, and drop it into the slot at the bottom center of the tub. Zip tie it to the two posts next to the slot.
4. Press the display into the corner guides, glass facing forward, so the crush ribs grip its edges and its mounting holes line up with the posts. Screw it down with the four M3 screws.
5. Screw the bezel on. It closes the top of the cable slot.
6. Hang the case on the keyholes. The cable exits from the bottom center and runs straight down.

## Check these before printing

The display's mechanical drawing isn't published, so a few numbers are assumptions. They are all parameters at the top of `case.scad` and can be changed in the OpenSCAD Customizer.

- **`disp_t`** (10 mm): distance from the front of the glass to the back face of the controller PCB, where it sits on the screw posts. This sets the post height, so it sets where the glass ends up. Measure your module and set `disp_t` to match.
- **`disp_holes`** (±34, ±62 mm from the module's center): positions of the display PCB's mounting holes. These are a guess. Measure your board and set them before printing, or the screws won't line up.
- **`active_off_x` / `active_off_y`** (0): offset of the visible area from the center of the module outline. Measure it on your module, or the window will be off-center.
- **Module outline** 134 × 80 mm and **active area** 108 × 64.8 mm come from vendor listings.
- **`led_flip`**: set it if you mount the LED bar rotated 180°, with the JST connector on the right.

The LED bar dimensions (board outline, M2 hole positions, LED and connector positions) come from the boards' KiCad files: exit-poll `led-bar.kicad_pcb` v0.2.0, and lightr `hw/10x54 - 9 - 2020/led-bar.kicad_pcb` v1.0. The height of the lightr bar's JST-PH connector isn't in the file. The mock-up assumes 4.8 mm, and the notch is open to the rim either way.

## Building

You need OpenSCAD 2024.10 or newer (for the Manifold backend and `--enable=lazy-union`) and Python 3.

```sh
make            # every variant: STLs into stl/, 3MFs into 3mf/ (narrow and slim in subfolders)
make lint       # evaluate every part of every variant with --hardwarnings
```

The 3MFs are built in two steps. OpenSCAD writes each color as a separate object (`--enable=lazy-union`). Then [`tools/assemble_3mf.py`](tools/assemble_3mf.py) (Python 3, standard library only) joins them into one object made of components. That's part of the core 3MF spec, so no slicer-specific data is written.

OpenSCAD 2024.10 writes the 3MF pieces without their colors, which doesn't matter because you assign filaments in the slicer anyway. A development snapshot also writes the colors. CI uses one, and you can run it locally through Docker:

```sh
make -B OPENSCAD="docker run --rm -u $(id -u):$(id -g) -v $PWD:/work -w /work openscad/openscad:dev openscad"
```

To open the assembly: open `case.scad` in OpenSCAD. Set `variant`, `part` and `explode` in the Customizer. On the command line, choose a variant with `-D 'variant="slim"'`.

## License

[MIT](LICENSE)
