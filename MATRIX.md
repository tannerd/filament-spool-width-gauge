# Filament spool fit matrix

[Spreadsheet data](fit-matrix.csv) · [Structured data](fit-matrix.json) · [Printable worksheet](four-reel-bench-sheet.svg) · [Maker kit](README.md)

The matrix pairs each of 25 container specifications with each of 20 spool specifications. All 500 rows are estimates of static storage. A spinning reel on a shaft needs a different model. Published dimensions can vary by version, production run and accessory. Use the number on the box and the exact spool type. A weight or volume label alone cannot distinguish the three different 32-quart bins or the different 1 kg reels.

## Use the files offline

Save the CSV or JSON file from the repository. Import the CSV as UTF-8, with a comma separator and a period for decimals. Set ID columns to **text**. There is one header row and one data row for each bin and spool pairing. The first column identifies the bin model. The JSON object has `schema_version`, `source_snapshot`, `assumptions` and `rows`. Each object in `rows` uses the CSV field names. No spreadsheet formulas or browser tools are required.

| Field | Meaning |
| --- | --- |
| `bin_id`, `bin_name` | Sterilite model number, HDX key beginning with `hdx` or an internal Really Useful Box key beginning with `r`, plus the published product description. |
| `inside_length_mm`, `inside_width_mm`, `inside_height_mm` | Published interior measurements along the three bin axes. Inch values are multiplied by 25.4. |
| `reel_id`, `reel_name` | Internal spool key and reference label. The same dimensions can legitimately appear under multiple labels. |
| `diameter_mm`, `rim_width_mm` | Outside flange diameter and full axial width across both outer faces. |
| `edge_length` | Total upright reels with their axles parallel to bin length. Several side-by-side rows can count. |
| `edge_width` | Total upright reels when all axles are turned 90 degrees in the horizontal plane. |
| `flat` | Total reels with the flanges horizontal, including all modeled layers. |
| `capacity`, `best_layout` | Largest count among the three separate options. Ties favor length, width, then flat. A zero count has layout `none`. |
| `four_row_length_left_mm` | Remaining inside length for exactly four upright reels in one row along the length. |
| `four_row_width_left_mm`, `four_row_height_left_mm` | Remaining space across and above that same row. All three margins must be at least zero for this row to pass. |
| `bin_source`, `reel_source` | Manufacturer references for the input dimensions. The kit calculates the capacity estimates independently. |

## Rebuild a result by hand

Assume 3 mm of breathing room at **each** of the six faces, including the floor and lid. Reserve 2 mm between neighboring items on every axis. Allow zero extra height for hardware. Use identical, rigid spools, parallel axes and a rectangular grid. Upright reels occupy one layer. The flat option permits multiple layers. The model ignores load limits, rolling, compression, diagonal packing, staggered rows, mixed orientations, shelf access and the space needed to reach a reel.

For any span `S` and one spool's extent `E` along it, the count is the larger of zero and `floor((S − 6 + 2) / (E + 2))`. For `k` positive items, required space is `k × E + (k − 1) × 2 + 6`. Exact equality passes in the model. Leave additional space if the measurement is uncertain.

For a reel of diameter `D` and rim width `R`, use these extents in order along length, width and height.

| Layout | Length | Width | Height |
| --- | ---: | ---: | ---: |
| Edge along length | R | D | D |
| Edge across width | D | R | D |
| Flat | D | D | R |

Multiply the three counts for each layout. Cap the height count at **one** for either edge layout. Compare the three products. Never sum them.

For `3932` and `b1`, the inside dimensions are 279.4 × 209.55 × 247.65 mm and the spool is 200 × 67 mm. The three grids are 3 × 1 × 1, 1 × 2 × 1 and 1 × 1 × 3. The first wins the tie at three. The specific four-reel row has margins of −0.6, +3.55 and +41.65 mm. Filtering just for a nonnegative length margin can miss an obstruction in width or height. A negative row margin does not exclude four reels in a different layout. For example, `1496` and `b1` have room for two stacks of two flat, while the height blocks every edge layout.

## Check the data

The December 28, 2026 snapshot was generated using SpoolCrib’s `model.js` presets, packing function and spacing calculation. Manufacturer or retailer URLs are supplied on every row. Comparisons are mathematical and have not been physically tested. Confirm current dimensions and allowable loads before stacking. The [measurement worksheet](four-reel-bench-sheet.svg) accommodates actual mixed widths in a single row.

To check the downloaded pair with Node.js 22 or later, place [check-matrix.mjs](check-matrix.mjs) beside the two files and run `node check-matrix.mjs`. It checks duplicate pairs, consistent dimensions, source URL structure and CSV parity. It independently counts whole spools in integer micrometres and verifies each layout and all three four-reel margins. It does not request any external URLs.

Maintainers who have a matching reference module can also run `node check-matrix.mjs --model PATH/TO/model.js`. This compares both files with the model. Adding `--write` regenerates the two data files. Review the source date, expected snapshot size and worked examples before refreshing a later edition.
