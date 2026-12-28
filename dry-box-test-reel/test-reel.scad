// SpoolCrib | Static clearance dummy, 2026-12-28. Print on the broad face.
// Measured rim stock plus the adhesive layer on ONE side, in mm.
// Set parts=1 to calibrate against actual materials before printing four.
outside_width = 67;
face_stack = 1.5;
parts = 4;
spacer = outside_width - 2 * face_stack;
assert(face_stack > 0 && face_stack <= 10);
assert(spacer >= 18 && spacer <= 160);
assert(parts == 1 || parts == 4);
echo("Check spacer length and both stacks",spacer,face_stack);
module post(L) {
    translate([0,9,0])
    linear_extrude(height=8)
    polygon([[0,-9],[2.4,-9],[6,-2],[L-6,-2],[L-2.4,-9],[L,-9],
             [L,9],[L-2.4,9],[L-6,2],[6,2],[2.4,9],[0,9]]);
}
for (i=[0:parts-1]) translate([0,22*i,0]) post(spacer);
