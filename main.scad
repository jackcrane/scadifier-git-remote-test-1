// A mounting plate with pegs and countersunk screw holes.
// Exercises include, use, nested folders and "../" paths.

include <cfg.scad>
use <parts/plate.scad>
use <parts/peg.scad>

// Hi there!d
// MARK: Assembly

module assembly() {
  plate();
  for (x = [-1, 1])
    translate([x * peg_spacing / 2, 0, plate_thickness])
      peg();
}

echo("plate size", plate_width, plate_depth, plate_thickness);

assembly();
