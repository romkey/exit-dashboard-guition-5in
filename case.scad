// Exit Dashboard case
// Guition JC8048W550 (ESP32-S3, 8MB PSRAM, 16MB flash) 5" 800x480 touch display
// Wall mounted in portrait, LED status bar above the screen behind a clear lens.
//
// Copyright (c) 2026 romkey
// SPDX-License-Identifier: MIT
//
// Coordinate system (as hung on the wall, looking at it):
//   X  left/right, 0 = case center
//   Y  up, 0 = bottom edge of the case
//   Z  out of the wall, 0 = back face of the tub (against the wall)
//
// Two printed pieces, each multi-color:
//   tub_multi    tub + tub_trim             back shell, printed back-down
//                                           (trim = side stripes + fin)
//   bezel_multi  bezel + bezel_trim + lens  front bezel, printed face-up
//                                           (trim = stripes + lens rim, lens = clear)
//
// Colored 3MF, one object per color (any slicer; merge into one multi-part object):
//   openscad --enable=lazy-union -D 'part="tub_multi"' -o 3mf/tub.3mf case.scad
// One STL per color, all sharing the same coordinates:
//   openscad -D 'part="tub_trim"' -o stl/tub_trim.stl case.scad
// Pick the variant (standard, narrow, slim) with -D 'variant="slim"'.

/* [Render] */
part = "assembly"; // [assembly, tub_multi, bezel_multi, tub, tub_trim, bezel, bezel_trim, lens]
// Exploded view gap for the assembly, mm
explode = 0; // [0:5:60]
// Show display and LED bar mock-ups in the assembly
show_mockups = true;

/* [Colors] */
// (alpha given explicitly: some OpenSCAD snapshots write 6-digit hex as fully transparent in 3MF)
color_main = "#f3e7cfff";   // cream body
color_accent = "#b22222ff"; // red stripes, lens rim, fin
color_lens = [1, 0.97, 0.9, 0.6];

/* [Variant] */
// standard: 148 mm wide, exit-poll LED bar, LEDs centered, front grills
// narrow:   120 mm wide, exit-poll LED bar, board centered (lens 10 mm off center), no front grills
// slim:     about 111 mm wide, lightr 10x54 LED bar, LEDs centered, no front grills
variant = "standard"; // [standard, narrow, slim]

/* [Case] */
// Case width for the standard and narrow variants (slim is derived from the display, below)
case_w_std = 148;
case_w_narrow = 120;
// Slim: room between each side of the display and the inner wall, for the
// plug in the display's UART port (on a long edge) and the bend of its wires
slim_side_room = 14;
case_h = 192;
// Tub depth: back face to the front rim the bezel sits on
tub_d = 30;
wall = 3;
back_t = 3;
corner_r = 10;
bezel_t = 3;

/* [Display: Guition JC8048W550] */
// Module outline, portrait (short side across)
disp_w = 80;
disp_h = 134;
// Front of glass to the back face of the controller PCB (where the spring fingers press)
disp_t = 10;
// Visible (active) area, portrait
active_w = 64.8;
active_h = 108;
// Extra bezel window around the active area, per side
window_margin = 1;
// Offset of the active area center from the module outline center (measure yours)
active_off_x = 0;
active_off_y = 0;
// Clearance around the module in the pocket
disp_gap = 0.5;

/* [Display retention: no screws] */
// Spring fingers press the back of the display PCB, holding the glass against the bezel.
// How far the finger tips stand proud of the PCB's nominal back face (their travel)
spring_preload = 1.5;
// Finger thickness and width (thicker = stiffer). PETG or PLA.
spring_t = 1.2;
spring_w = 6;
// Finger length (it rises at 45° so it prints without supports)
spring_l = 16;
// Corner guides: length of each leg along the display edges. Kept short so the
// long edges stay clear for the plug in the UART port.
guide_leg = 7;
guide_t = 1.6;
// Crush ribs on the guides: interference with the display edge (they flatten slightly)
crush = 0.15;

/* [LED bar: pdxhackerspace-exit-poll led-bar v0.2.0 (standard, narrow)] */
// Positions along the PCB are from its left edge, LED side facing you
ep_pcb_len = 110;
// LED centers
ep_led_xs = [30, 40, 50, 60, 70, 80, 90, 100];
// M2 mounting holes along the PCB centerline
ep_hole_xs = [2.5, 107.5];
// JST connector center
ep_conn_x = 11;

/* [LED bar: lightr 10x54, 9 x WS2812B-2020 (slim)] */
lt_pcb_len = 54;
lt_led_xs = [17, 20.5, 24, 27.5, 31, 34.5, 38, 41.5, 45];
lt_hole_xs = [2.5, 51.5];
// J1 (data in), side-entry JST-PH on the LED face, opening toward the bottom edge
lt_conn_x = 10.2;

/* [LED bar: both] */
led_pcb_h = 10;
led_pcb_t = 1.6;
// Height of the LED bar centerline on the case
led_y = 176;
// Back face of the LED PCB above the tub's back face (≈ middle of the case depth)
led_pcb_z = 15;
// Rotate the LED bar 180° (input connector on the right; on the lightr bar
// this also turns the connector openings upward, away from the cable notch)
led_flip = false;
// M2 pilot hole: 1.7 for self-tapping M2, 3.2 for M2 heat-set inserts
led_pilot_d = 1.7;

/* [Lens] */
// Lens width, standard, narrow and slim (narrow and slim are just wider than the LED span)
lens_w_std = 88;
lens_w_narrow = 80;
lens_w_slim = 42;
lens_h = 12;
lens_rim = 2;

/* [Hardware] */
// Bezel screws: M3. Pilot 2.5 for self-tapping, 4.0 for M3 heat-set inserts
bezel_pilot_d = 2.5;
bezel_clear_d = 3.4;
bezel_csk_d = 6.5;
// Wall screw keyholes
keyhole_head_d = 8.5;
keyhole_shank_d = 4.2;
keyhole_x = 45;
keyhole_y = 140;
// USB cable exit at bottom center
usb_cable_d = 6.5;
usb_slot_depth = 12;

/* [Style] */
rib_w = 2.2;
rib_h = 1.2;
rib_pitch = 4;
// Fin height above the top of the case
fin_h = 34;
fin_t = 4;

/* [Hidden] */
$fn = 48;
eps = 0.01;

// ---------- derived layout ----------
part_t = 1.6;                                    // LED chamber partition
part_top = led_y - led_pcb_h / 2 - 3;
part_bot = part_top - part_t;
disp_y0 = part_bot - disp_gap - disp_h;          // bottom of display module
disp_cy = disp_y0 + disp_h / 2;
disp_z0 = tub_d - disp_t;                        // back of display module

win_w = active_w + 2 * window_margin;
win_h = active_h + 2 * window_margin;
win_cx = active_off_x;
win_cy = disp_cy + active_off_y;

assert(variant == "standard" || variant == "narrow" || variant == "slim", str("unknown variant: ", variant));
narrow = variant == "narrow";
slim = variant == "slim";

case_w = slim ? disp_w + 2 * (disp_gap + slim_side_room + wall)
       : narrow ? case_w_narrow : case_w_std;
lens_w = slim ? lens_w_slim : narrow ? lens_w_narrow : lens_w_std;
front_grills = variant == "standard";

led_pcb_len = slim ? lt_pcb_len : ep_pcb_len;
led_xs = slim ? lt_led_xs : ep_led_xs;
led_hole_xs = slim ? lt_hole_xs : ep_hole_xs;
led_conn_x = slim ? lt_conn_x : ep_conn_x;

led_mid = (led_xs[0] + led_xs[len(led_xs) - 1]) / 2;
// standard and slim: the LED array is centered on the case; narrow: the PCB is
led_center = narrow ? led_pcb_len / 2 : led_mid;
function led_local_to_x(lx) = led_flip ? (led_center - lx) : (lx - led_center);
led_pcb_x0 = min(led_local_to_x(0), led_local_to_x(led_pcb_len));
lens_cx = led_local_to_x(led_mid);      // lens is always centered on the LEDs
led_conn_cx = led_local_to_x(led_conn_x);

// narrow: the off-center lens rim reaches x = 52, so the top screws move out
// into the corners to keep their countersinks clear of it
bezel_screw_top_x = narrow ? case_w / 2 - 8 : case_w / 2 - 14;
bezel_screws = [for (s = [-1, 1]) [s * (case_w / 2 - 10), 9],
                for (s = [-1, 1]) [s * bezel_screw_top_x, 186.5]];
stripes_low = [13.5, 17.5, 21.5];
stripes_high = [led_y - rib_pitch, led_y, led_y + rib_pitch];

inner_w = case_w - 2 * wall;

// ---------- 2D helpers ----------
module rrect(w, h, r) {
  translate([-w / 2, 0]) offset(r = r) offset(delta = -r) square([w, h]);
}

module outline2d() { rrect(case_w, case_h, corner_r); }
module inner2d() { offset(delta = -wall) outline2d(); }

module stadium(w, h) {
  hull() for (s = [-1, 1]) translate([s * (w - h) / 2, 0]) circle(d = h);
}

// ---------- tub (back shell) ----------
module tub() {
  difference() {
    union() {
      difference() {
        linear_extrude(tub_d) outline2d();
        translate([0, 0, back_t]) linear_extrude(tub_d) inner2d();
      }
      intersection() {
        linear_extrude(tub_d) inner2d();
        tub_internals();
      }
    }
    tub_cuts();
  }
}

module tub_internals() {
  // light chamber partition between the LED bar and the display cavity
  translate([-case_w / 2, part_bot, 0]) cube([case_w, part_t, tub_d]);

  // LED bar standoffs
  for (hx = led_hole_xs)
    translate([led_local_to_x(hx), led_y, 0]) cylinder(d = 5, h = led_pcb_z);

  // bezel screw bosses
  for (p = bezel_screws) translate(p) cylinder(d = 7, h = tub_d);

  display_guides();

  // spring fingers pressing the display PCB toward the bezel, 5 mm in from
  // each corner, rising toward the corner
  for (sx = [-1, 1]) {
    display_spring(sx * (disp_w / 2 - 6), disp_y0 + 5, -1);
    display_spring(sx * (disp_w / 2 - 6), disp_y0 + disp_h - 5, 1);
  }

  // wall keyhole blocks
  // (tall enough to cover the pocket's pointed roof, see tub_cuts)
  for (sx = [-1, 1]) translate([sx * keyhole_x - 8, keyhole_y - 7, 0]) cube([16, 24, back_t + 7.5]);

  // zip tie posts for cable strain relief beside the USB exit
  for (sx = [-1, 1]) translate([sx * 9 - 1.5, wall + 4, 0]) cube([3, 4, tub_d - 6]);
}

// Corner guides locate the display side to side and up/down. They sit at the
// four corners only, so nothing runs along the long edges where the UART plug
// and its wires come out. The partition above the display is the top stop.
// Each guide face has a vertical crush rib that grips the display edge.
module display_guides() {
  h = tub_d - 0.2;
  gx = disp_w / 2 + disp_gap;     // inner face of the side guides
  gy0 = disp_y0 - disp_gap;       // inner face of the bottom guides
  for (sx = [-1, 1]) mirror([sx < 0 ? 1 : 0, 0, 0]) {
      // bottom corner: L
      translate([gx, gy0 - guide_t, 0]) cube([guide_t, guide_leg + guide_t, h]);
      translate([gx - guide_leg, gy0 - guide_t, 0]) cube([guide_leg + guide_t, guide_t, h]);
      // top corner: side leg hanging from the partition
      translate([gx, part_bot - guide_leg, 0]) cube([guide_t, guide_leg + eps, h]);
      // crush ribs
      crush_rib([gx, gy0 + guide_leg / 2]);
      crush_rib([gx, part_bot - guide_leg / 2]);
      crush_rib([gx - guide_leg / 2, gy0]);
      crush_rib([disp_w / 2 - 4, part_bot]);
    }
}

// vertical rib centered on a guide face, standing (disp_gap + crush) proud of
// it over the display's depth, pointed at the top as a lead-in and coned at
// the bottom so it grows out of the guide at 45° instead of starting in midair
module crush_rib(p) {
  r = disp_gap + crush;
  top = tub_d - 0.2;
  translate([p[0], p[1], 0]) hull() {
      translate([0, 0, disp_z0 - r]) cylinder(r = 0.01, h = 0.01, $fn = 4);
      translate([0, 0, disp_z0]) cylinder(r = r, h = top - disp_z0 - 1.5, $fn = 16);
      translate([0, 0, top - 0.01]) cylinder(r = 0.05, h = 0.01, $fn = 4);
    }
}

// Spring finger: a pillar, then a thin leaf rising at 45° (prints without
// supports) to a rounded nub at (x, y_tip) that stands spring_preload proud of
// the display's back face. dir = +1 leans the leaf toward +Y, -1 toward -Y.
module display_spring(x, y_tip, dir) {
  zc = disp_z0 + spring_preload - 1.5;   // nub center (nub d = 3)
  run = spring_l * cos(45);
  zb = zc - run;
  yb = y_tip - dir * run;
  translate([x - spring_w / 2, 0, 0]) rotate([90, 0, 90]) linear_extrude(spring_w) {
        translate([yb - 2.5, 0]) square([5, zb + spring_t / 2]);
        hull() {
          translate([yb, zb]) circle(d = spring_t, $fn = 16);
          translate([y_tip, zc]) circle(d = spring_t, $fn = 16);
        }
        // teardrop nub: the sharp point underneath keeps it printable
        // without supports (no flat ceiling anywhere)
        hull() {
          translate([y_tip, zc]) circle(d = 3, $fn = 24);
          polygon([[y_tip - 0.5, zc - 1.6], [y_tip + 0.5, zc - 1.6], [y_tip, zc - 2.15]]);
        }
      }
}

module tub_cuts() {
  // LED standoff pilot holes
  for (hx = led_hole_xs)
    translate([led_local_to_x(hx), led_y, back_t]) cylinder(d = led_pilot_d, h = tub_d);

  // bezel screw pilot holes
  for (p = bezel_screws) translate([p[0], p[1], back_t]) cylinder(d = bezel_pilot_d, h = tub_d);

  // cable notches through the partition, in front of the LED bar's JST
  // connector (and its mirror, for a flipped bar), for the cable to the
  // display's UART port. Slim: the lightr bar's plug sits on the LED face with
  // its wires pointing down, so the notch is wider and reaches back to the PCB.
  notch_w = slim ? 12 : 10;
  notch_z = slim ? led_pcb_z + led_pcb_t - 0.6 : tub_d - 8;
  for (sx = [-1, 1])
    translate([sx * abs(led_conn_cx) - notch_w / 2, part_bot - 1, notch_z])
      cube([notch_w, part_t + 2, tub_d - notch_z + 1]);

  // USB cable exit: slot open at the rim so the cable drops in, bezel closes it
  translate([0, -1, tub_d - usb_slot_depth]) {
    rotate([-90, 0, 0]) cylinder(d = usb_cable_d, h = wall + 2);
    translate([-usb_cable_d / 2, 0, 0]) cube([usb_cable_d, wall + 2, usb_slot_depth + 1]);
  }

  // keyholes: head drops in at the bottom, slides down onto the shank slot above
  for (sx = [-1, 1]) translate([sx * keyhole_x, keyhole_y, 0]) {
      translate([0, 0, -eps]) cylinder(d = keyhole_head_d, h = back_t + 2);
      translate([-keyhole_shank_d / 2, 0, -eps]) cube([keyhole_shank_d, 9, back_t + eps]);
      translate([0, 9, -eps]) cylinder(d = keyhole_shank_d, h = back_t + eps);
      // pocket for the screw head, 3 mm tall, with a 45° pointed roof so it
      // prints without supports
      hull() for (y = [0, 9]) translate([0, y, back_t - 1]) {
          cylinder(d = keyhole_head_d, h = 3);
          translate([0, 0, 3 - eps]) cylinder(d1 = keyhole_head_d, d2 = 0.02, h = keyhole_head_d / 2);
        }
    }

  // unnecessary side grills
  for (sx = [-1, 1], i = [0:13]) {
    y = 58 + i * 6;
    // slot through the side wall with a 45° pointed top (no flat ceiling)
    translate([sx * (case_w / 2 - wall / 2), y, 9]) hull() {
        for (z = [0, tub_d - 17])
          translate([0, 0, z]) rotate([0, 90, 0]) cylinder(d = 2.4, h = wall + 2, center = true);
        translate([0, 0, tub_d - 17 + 1.2 * sqrt(2)]) cube([wall + 2, 0.01, 0.01], center = true);
      }
  }
}

// side stripes and the fin (accent color)
module tub_trim() {
  for (sx = [-1, 1], y = concat(stripes_low, stripes_high))
    translate([sx > 0 ? case_w / 2 : -case_w / 2 - rib_h, y - rib_w / 2, 0])
      cube([rib_h, rib_w, tub_d]);
  fin();
}

module fin() {
  r = 3;
  depth = tub_d - 2;
  translate([0, case_h, 0]) rotate([0, -90, 0]) linear_extrude(fin_t, center = true) {
        // profile in (z, height): tall at the wall, sweeping down toward the front
        offset(r = r) offset(delta = -r) polygon([[0, 0], [depth, 0], [depth * 0.55, fin_h * 0.25], [0, fin_h]]);
        square([depth - 2 * r, r]);
      }
}

// ---------- bezel (front) ----------
module bezel_screw_holes() {
  for (p = bezel_screws) translate(p) {
      translate([0, 0, -eps]) cylinder(d = bezel_clear_d, h = bezel_t + 1);
      csk = (bezel_csk_d - bezel_clear_d) / 2;
      translate([0, 0, bezel_t - csk]) cylinder(d1 = bezel_clear_d, d2 = bezel_csk_d + 2 * eps, h = csk + eps);
    }
}

module window_cut() {
  ch = 1.5;  // chamfer on the front edge of the window
  translate([win_cx, win_cy, 0]) {
    translate([-win_w / 2, -win_h / 2, -eps]) cube([win_w, win_h, bezel_t + 2 * eps]);
    translate([0, 0, bezel_t - ch])
      linear_extrude(ch + eps, scale = [(win_w + 2 * ch) / win_w, (win_h + 2 * ch) / win_h])
        square([win_w, win_h], center = true);
  }
}

module bezel_grills() {
  for (sx = [-1, 1], i = [0:3])
    translate([sx * (48 + i * 3.6), disp_cy, -eps])
      linear_extrude(bezel_t + 2 * eps) hull() for (y = [-48, 48]) translate([0, y]) circle(d = 2.4);
}

module lens2d() { translate([lens_cx, led_y]) stadium(lens_w, lens_h); }

module bezel() {
  difference() {
    linear_extrude(bezel_t) outline2d();
    window_cut();
    translate([0, 0, -eps]) linear_extrude(bezel_t + 2 * eps) lens2d();
    if (front_grills) bezel_grills();
    bezel_screw_holes();
  }
}

module lens() { linear_extrude(bezel_t) lens2d(); }

// raised stripes and lens rim (accent color), wrapping around the bezel edges
module bezel_trim() {
  half = case_w / 2;
  gap = lens_w / 2 + lens_rim + 2;
  stripe_l = -half - rib_h;            // left stripes end at lens_cx - gap
  stripe_r = half + rib_h;             // right stripes start at lens_cx + gap
  // low stripes: full width
  for (y = stripes_low) translate([-half - rib_h, y - rib_w / 2, bezel_t]) cube([case_w + 2 * rib_h, rib_w, rib_h]);
  // high stripes: run into the lens from both sides
  for (y = stripes_high) {
    if (lens_cx - gap > stripe_l)
      translate([stripe_l, y - rib_w / 2, bezel_t]) cube([lens_cx - gap - stripe_l, rib_w, rib_h]);
    if (stripe_r > lens_cx + gap)
      translate([lens_cx + gap, y - rib_w / 2, bezel_t]) cube([stripe_r - lens_cx - gap, rib_w, rib_h]);
  }
  // stripe ends on the bezel side edges, continuing the tub side stripes
  for (sx = [-1, 1], y = concat(stripes_low, stripes_high))
    translate([sx > 0 ? half : -half - rib_h, y - rib_w / 2, 0]) cube([rib_h, rib_w, bezel_t]);
  // lens rim
  translate([0, 0, bezel_t]) linear_extrude(rib_h) difference() {
        offset(r = lens_rim) lens2d();
        lens2d();
      }
}

// ---------- mock-ups ----------
module display_mock() {
  color("dimgray") translate([-disp_w / 2, disp_y0, disp_z0 + 1.6]) cube([disp_w, disp_h, disp_t - 1.6]);
  color("darkgreen") translate([-disp_w / 2, disp_y0, disp_z0]) cube([disp_w, disp_h, 1.6]);
  color([0.1, 0.2, 0.5]) translate([win_cx - active_w / 2, win_cy - active_h / 2, tub_d - 0.2]) cube([active_w, active_h, 0.25]);
}

module ledbar_mock() {
  translate([0, 0, led_pcb_z]) {
    color("darkgreen") translate([led_pcb_x0, led_y - led_pcb_h / 2, 0]) difference() {
          cube([led_pcb_len, led_pcb_h, led_pcb_t]);
          for (hx = led_hole_xs) translate([led_local_to_x(hx) - led_pcb_x0, led_pcb_h / 2, -1]) cylinder(d = 2.2, h = 4);
        }
    led_s = slim ? 2 : 5;  // WS2812B-2020 vs 5050
    for (lx = led_xs) color("white") translate([led_local_to_x(lx) - led_s / 2, led_y - led_s / 2, led_pcb_t]) cube([led_s, led_s, slim ? 0.8 : 1.6]);
    if (slim)  // side-entry JST-PH J1, opening toward the bottom edge
      color("ivory") translate([led_conn_cx - 5, led_y + led_pcb_h / 2 - 8.9, led_pcb_t]) cube([10, 7.7, 4.8]);
    else
      color("ivory") translate([led_conn_cx - 3.5, led_y - 2.5 - 1, led_pcb_t]) cube([7, 6, 6]);
  }
}

// ---------- assembly ----------
module assembly() {
  piece("tub");
  piece("tub_trim");
  if (show_mockups) {
    translate([0, 0, explode * 0.4]) display_mock();
    translate([0, 0, explode * 0.4]) ledbar_mock();
  }
  translate([0, 0, tub_d + explode]) {
    piece("bezel");
    piece("bezel_trim");
    piece("lens");
  }
}

// one colored body of a printed piece
module piece(name) {
  if (name == "tub") color(color_main) tub();
  else if (name == "tub_trim") color(color_accent) tub_trim();
  else if (name == "bezel") color(color_main) bezel();
  else if (name == "bezel_trim") color(color_accent) bezel_trim();
  else if (name == "lens") color(color_lens) lens();
  else assert(false, str("unknown part: ", name));
}

// Each body is emitted at top level, so a lazy-union 3MF export gets one
// object per color.
pieces = part == "tub_multi" ? ["tub", "tub_trim"]
       : part == "bezel_multi" ? ["bezel", "bezel_trim", "lens"]
       : [part];

if (part == "assembly") assembly();
else for (p = pieces) piece(p);
