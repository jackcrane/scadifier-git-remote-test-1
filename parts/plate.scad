include <../cfg.scad>
use <../lib/shapes.scad>
use <hardware/screw_hole.scad>

// The base, with a screw hole near each corner.
module plate() {
  difference() {
    rounded_box(plate_width, plate_depth, plate_thickness, corner_radius);
    for (x = [-1, 1], y = [-1, 1])
      translate([
        x * (half(plate_width) - screw_inset),
        y * (half(plate_depth) - screw_inset),
        0
      ])
        screw_hole(plate_thickness);
  }
}

// Shown when this file is opened on its own.
plate();
