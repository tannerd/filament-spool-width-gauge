// SpoolCrib  |  Parametric rim-width gauge  |  units in millimetres
// Print flat at actual size. Verify the opening at the root and tips.
// Select direct mode to specify the opening instead of using row dimensions.

use_row_dimensions = true;
opening_mm = 67;            // [10:0.1:180]
clear_length_mm = 279.4;
number_of_spools = 4;       // [1:99]
end_margin_mm = 3;
between_spools_mm = 2;
jaw_mm = 8;
reach_mm = 37;
thickness_mm = 3;

assert(number_of_spools >= 1 && floor(number_of_spools) == number_of_spools);
assert(end_margin_mm >= 0 && between_spools_mm >= 0);
assert(jaw_mm > 0 && reach_mm > 0 && thickness_mm > 0);

max_slot = (clear_length_mm - 2 * end_margin_mm -
            (number_of_spools - 1) * between_spools_mm) / number_of_spools;
slot = use_row_dimensions ? floor(10 * max_slot + 0.00000001) / 10 : opening_mm;
assert(slot >= 10 && slot <= 180, "Use an opening from 10 to 180 mm");
overall = slot + jaw_mm * 2;
height = jaw_mm + reach_mm;
echo("Opening, mm", slot);
linear_extrude(height = thickness_mm)
    polygon(points = [[0,0], [overall,0], [overall,height], [overall-jaw_mm,height],
                      [overall-jaw_mm,jaw_mm], [jaw_mm,jaw_mm], [jaw_mm,height], [0,height]]);
