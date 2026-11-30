include <../../cfg.scad>

// A countersunk hole through a part of the given thickness.
module screw_hole(thickness) {
  head_depth = (screw_head_diameter - screw_diameter) / 2;
  translate([0, 0, -0.1])
    cylinder(d = screw_diameter, h = thickness + 0.2);
  translate([0, 0, thickness - head_depth])
    cylinder(d1 = screw_diameter, d2 = screw_head_diameter, h = head_depth + 0.01);
}

screw_hole(4);
