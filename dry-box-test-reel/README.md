# Make a 200 mm dry-box test reel

![Illustrated exploded view with four printable posts and two card rims](test-reel.png)

**For a static check with an empty box.** Use this when buying a second roll, checking the guides or working out where a lid may foul a rim. A buyer can use the paper pattern alone to check the side profile. No axles or bearings required for this mock-up.

[Print the half-rim at 100%](rim-template-200mm.pdf) · [67 mm version](posts-for-67mm.stl) · [54 mm version](posts-for-54mm.stl) · [Edit the OpenSCAD source](test-reel.scad)

## Which width?

[marcel293's original two-spool holder, model 97443](https://www.printables.com/model/97443-filament-spool-holder-for-dry-box), gives a maximum diameter of 200 mm and width of 67 mm. The pictured reels are 54 mm wide. Both examples here use a 200 mm disc for a limiting case. It is possible for a nominally smaller roll to bind on guides. These are original test pieces. Check the revision of your own holder. No claim of physical testing, approval by the designer or guaranteed fit.

| Finished width | Card and adhesive per side | Each post | Quantity |
| --- | ---: | ---: | ---: |
| 54 mm | 1.5 mm | 51 mm | 4 |
| 67 mm | 1.5 mm | 64 mm | 4 |

If the stock varies, measure it. Subtract both face stacks from your desired overall width. For 67 mm with 2 mm per side, the post should measure 63 mm. Set outside_width and face_stack in the source, choose one post for calibration or four for a plate, render and export. Use 100% scale. Scaling the whole plate changes the pad dimensions too.

## Assemble

1. Print the PDF at actual size. Reject it if either 50 mm check line is off. Cut out the half-rim and trace it on stiff flat card. Mark the top, base, side and center points. Flip about the straight side and complete the disc with the opposite side mark. Make two matching discs. Check two perpendicular diameters.
2. Print one STL plate flat, four posts, using the supplied orientation. The larger plate occupies 64 × 84 × 8 mm before any brim. A 0.2 mm layer is a starting point. Each post has two 18 × 8 mm contact faces. Verify the actual post length with calipers.
3. Center one post on each of the four outer marks, 60 mm from the disc center. Bond the short end pads with adhesive compatible with both materials. Keep the posts square. Align the second disc and allow the joints to cure. Measure the entire width at each post. Check for bowing.
4. Set it gently between empty, stationary guides. Check each bay, the adjacent reel and the closed lid. Stop at resistance. Do not run, feed, spin, heat or carry filament on this mock-up. Repeat any close check with the real reel. Card cannot validate load, drag, heat tolerance, axle fit or feed path.

[Compare one-, two- and four-spool projects](https://www.printables.com/@TannerDery_5939139/collections/4059006) · [Measure a storage row with SpoolCrib](https://spoolcrib.pages.dev/storage/fit-bars/?utm_source=github&utm_medium=referral&utm_campaign=first100). Keep moving hardware clearances separate from static row calculations.

Original AI-assisted prototype by SpoolCrib, December 28, 2026. Personal use. The diagram is a digital illustration. Both STL plates were checked digitally for dimensions and closed edges. No physical build test. The website contains disclosed affiliate links.
