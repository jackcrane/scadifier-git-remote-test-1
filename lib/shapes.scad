// Small helpers shared by the parts.

function half(value) = value / 2;

// A box with rounded vertical edges, centered on X and Y.
module rounded_box(width, depth, height, radius) {
  linear_extrude(height)
    offset(r = radius)
      square([width - 2 * radius, depth - 2 * radius], center = true);
}
