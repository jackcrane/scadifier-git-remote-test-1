include <../cfg.scad>

// A peg with a chamfered tip.
module peg(chamfer = 1) {
  cylinder(d = peg_diameter, h = peg_height - chamfer);
  translate([0, 0, peg_height - chamfer])
    cylinder(d1 = peg_diameter, d2 = peg_diameter - 2 * chamfer, h = chamfer);
}

peg();
