# Filament spool width gauge

Print a small U-shaped gauge to find out whether your filament spools will fit side by side in a storage bin. The opening checks the full width across both flanges. No supports are designed into the flat shape.

![A 66.8 mm gauge and a side view showing where to measure a spool](spool-width-guide.png)

**[Set your own opening and download an STL](https://spoolcrib.pages.dev/gauge/?utm_source=github&utm_medium=referral&utm_campaign=first100)** · [Compare storage boxes](https://spoolcrib.pages.dev/?utm_source=github&utm_medium=referral&utm_campaign=first100) · [Combine mixed widths](https://spoolcrib.pages.dev/mixed/?utm_source=github&utm_medium=referral&utm_campaign=first100)

[Download the one-page fit sheet (PDF)](SpoolCrib-fit-sheet.pdf) for a worked four-spool example, 180 mm scale and a QR link to the planner. Use it on screen or at a makerspace. Print at actual size and verify the control length if measuring with the ruler.

## Pick the right file

| Jaw opening | Overall width | Download |
| --- | --- | --- |
| 65 mm | 81 mm | [65 mm STL](stl/gauge-65mm.stl) |
| 66.8 mm | 82.8 mm | [Four-spool example STL](stl/gauge-66.8mm.stl) |
| 67 mm | 83 mm | [67 mm STL](stl/gauge-67mm.stl) |
| 68 mm | 84 mm | [68 mm STL](stl/gauge-68mm.stl) |
| 70 mm | 86 mm | [70 mm STL](stl/gauge-70mm.stl) |

Every gauge is 45 mm long and 3 mm thick with 37 mm of usable reach. Open the STL and use the download button for the raw file. For an editable model, open [spool-width-gauge.scad](spool-width-gauge.scad) in OpenSCAD. Switch off `use_row_dimensions` for a fixed opening, render and export as STL.

No printer handy? Save the [paper scale](paper-gauge.svg), print it on landscape paper at 100% and check that the 100 mm line measures exactly 100 mm.

## Why 66.8 mm?

A bin has 11 inches of usable inside length. Four 67 mm spools almost fit when you reserve 3 mm at both ends and 2 mm between pairs.

| Step | Millimetres |
| --- | ---: |
| 11 inches multiplied by 25.4 | 279.4 |
| Subtract both end margins | 273.4 |
| Subtract three gaps | 267.4 |
| Divide among four reels | 66.85 |
| Round down to one decimal place | **66.8** |

Four 67 mm rims would require 280 mm at these settings. That 0.6 mm difference is easy to miss. These margins are adjustable choices. [Check the worked example and sources](https://spoolcrib.pages.dev/guides/sterilite-19-quart/?utm_source=github&utm_medium=referral&utm_campaign=first100).

## How to use it

1. Print with the broad U face flat on the bed, opening in the XY plane. Import in millimetres and leave scaling at 100%.
2. Verify the printed gap at the tips and near the base with calipers. The smallest measurement is the one that matters. Label the actual opening on the gauge.
3. Slip the gauge across both rims near their edge. Rotate the spool and repeat. Keep the arms relaxed. A bowed flange or clip may be the widest point.
4. Measure the box across its narrowest usable floor and check the diameter against both width and closed lid height. If the fit is close, test the actual parts.

The mesh files were checked digitally for closed edges, volume and jaw width. No physical print test is claimed. Use a rigid ruler or calipers for borderline fits.

![Illustrated box layout showing three 67 mm spools and the inside dimensions](three-spools.png)

Made for [SpoolCrib](https://spoolcrib.pages.dev/?utm_source=github&utm_medium=referral&utm_campaign=first100). All five models are free to print for your own use. The linked site includes disclosed affiliate links. The files work offline without an account, sign-up or purchase.
