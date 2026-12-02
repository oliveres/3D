# RISER cable breakout box — revision 17

Two printed halves route continuous optical fibres from one oval RISER cable into two corrugated conduits. There is no optical splitting device, splice tray, or storage loop. Two integral ears on one long side attach the base to a single vertical rack rail.

## Starting dimensions

- Assembled: **46 mm wide × 32 mm high × 122 mm long**. Each shell half is 16 mm high at the default cable dimensions. The base divider extends to Z=21.25 mm at the defaults, making the exported base 21.25 mm tall. The base is approximately 73 mm wide with ears on either the left or the right side.
- RISER inlet: nominal ellipse **13.2 × 13.7 mm**, based on the user's 48-fibre cable measurements. This is a starting envelope, not a universal dimension for 48 fibres. A stop seats the **1.5 mm jacket at Y=14 mm**; a **2 mm extension** reaches Y=16 mm and leaves a **10.2 × 10.7 mm fibre passage**. The passage tracks both configured cable axes minus 3 mm.
- Two outlet conduits: nominal 16 mm, **measured outside diameter 15.8 mm and inside diameter 10.5 mm**. Centres are 23.8 mm apart.
- Main walls: 2.6 mm; flat outside floors: 3 mm. Saddles are integral with the floors.
- Two screw centres next to the inlet: (6.5, 7) and (39.5, 7) mm; the outlet screw is at (23, 117) mm. XY origin is the inlet-side outside corner.

## Parameters

The OpenSCAD source exposes the RISER ellipse width and height (each 6–18 mm) and the common conduit outside diameter (10–16 mm) and inside diameter (4–14 mm). The inside diameter must be at least 2 mm smaller than the outside diameter. These are measured cable dimensions; the model adds its neck relief and ribs. No 12- or 24-fibre presets are invented without measurements.

**[Open the browser configurator](https://oliveres.github.io/3D/riser-splitter/)**

Set the four cable dimensions and choose left or right rack ears, then click **Apply dimensions**. Both parts are generated in the browser using the same OpenSCAD source as the supplied STL files. Custom dimensions may take about a minute; the two default rack variants are ready immediately. Download the base and lid separately. Changing rack side does not change the lid.

For offline use, extract `RISER_Splitter_v17.zip` and open `index.html`; keep `configurator.js` beside it. The CAD runtime and model source are embedded, so no server, installation, account or network connection is required. The standalone OpenSCAD file can also be edited and exported independently.

The cable dimensions and mounting side are editable in the preview; screw pilot diameter and conduit-rib interference are additional OpenSCAD parameters. Larger conduits require a wider case to retain material around the middle screw.

## Automatic height

The shell footprint is 46 × 122 mm and the assembled default height is **32 mm**. Enlarged tie-head openings retain the previous pocket floor depth, so they do not increase the enclosure height.

Height is calculated from the larger of the RISER ellipse height and conduit outside diameter. Each half accommodates the cable radius, the 5 mm tie-head pocket and at least 3 mm of material below it. The 12 mm-deep blind screw pilots also retain at least 3 mm of material beneath them. The result is rounded upwards to the next 0.5 mm per half. Within the current parameter ranges, the assembled height is 30–34 mm.

At the defaults, the thinnest floor below a tie-head pocket is **3.1 mm**, below the conduit tie tunnel **5.3 mm**, and below the blind screw pilots **4 mm**. The main floor remains 3 mm. The configurator updates the height readout and assembled preview after rebuilding.

## Rack mounting

The two ears are **part of the base**, combined into one solid before any holes or channels are cut. They share a coplanar rear face with the enclosure floor, so the base prints flat as one piece.

- Two **Ø6.6 mm through holes for M6 on the selected side**, **44.45 mm centre to centre vertically**. They are at Y=38.775 and 83.225 mm relative to the inlet end.
- Hole axes are **18 mm outside the side wall**. Choose **left** or **right** when looking into the open base. Rack-side selection does not change the lid.
- Ear thickness: **4 mm**. Rounded 3 mm root blends and broad, curved buttresses reach **12 mm up the wall**, with additional ramps into the floor. The ear and body overlap as solid geometry; there are no separate touching shells or internal joining faces.
- Use the **middle square hole of each of two adjacent U units**. The two ears are centred along the new 122 mm body, with their midpoint 61 mm from either end. Both holes move 25 mm towards the outlets relative to revision 16 while retaining their 1U (44.45 mm) spacing. Allow space beyond both mounting holes for the enclosure and cables.
- Use **M6 cage nuts and flat washers**, with washer outside diameter no larger than 16 mm to clear the buttresses. Choose screw length to suit the 4 mm ear, washer, rail and cage nut. These are separate from the three Ø3 × 25 mm self-tapping enclosure screws. Seat the washers without crushing the plastic.

The rail pattern repeats 15.875 / 15.875 / 12.7 mm, giving 44.45 mm per U. Primary references: [Schrack rack-rail dimension drawing, last page](https://image.schrack.com/katalogseiten/k_ntsche1-40-43_en.pdf) (dimensions rounded to 15.87/15.88), and [Hammond rack unit and mounting hardware guide](https://www.hammfg.com/dci/faq). This confirms the hole pattern, not the strength of the printed enclosure or clearance to every manufacturer's rail return flange.

## Fibre divider and outlet guides

The central divider belongs to the **base only**. Before the funnels, its top follows the upper edge of the conduit inside bore: joint height plus half the configured inside diameter. From the funnel mouths at **Y=98 mm**, it slopes linearly down over **10 mm** to the conduit stop at **Y=108 mm**, ending flush with the shell joint plane. At the defaults, the slope runs from **Z=21.25 to 16 mm**, or **18.25 to 13 mm above the 3 mm inside floor**. The minimum gap below the inside lid floor remains **7.75 mm**. There is no opposing fin in the lid.

The divider begins at Y=83 mm with a **1.2 mm-radius rounded nose** and ends exactly at the **conduit seating shoulder, Y=108 mm**, 14 mm inside the outlet face. It does not continue into the conduit neck or ZIP-tie area. Its sides retain the smooth joins to the flared guide mouths. A 0.3 mm lateral clearance recess in the lid stops before the tie passage; the normal neck and tie geometry continues towards the outlets. The enlarged 9 × 8 mm ZIP-head openings remain.

Use the matching revision 17 base and lid. Both parts are 50 mm longer than revision 16. Divider start height adjusts with the conduit inside diameter, and its end follows the shell half height. The configurator reports both heights and the minimum lid clearance.

Each outlet has a **10 mm-long smooth flare**, from a **14.0 mm mouth to a 9.9 mm exit** at the default settings. The exit is deliberately 0.6 mm smaller in diameter than the measured 10.5 mm conduit bore: this leaves 0.3 mm radial margin before the cut edge. It does not prove alignment for every corrugation shape or compensate for a badly deformed cut end.

An annular shoulder positions each conduit end **14 mm inside the outlet face**. The guides stop at the conduit ends; there is no fragile sleeve projecting into the tubes. Keep the ends square and free of burrs, and verify the transition with the actual tubes before routing fibres. Confirm the required fibre bend radius against the paths in the box; the fin does not establish a universal bend-radius rating.

## Assembly

1. Pre-thread one approximately 3.6 mm wide ZIP tie through each U-shaped passage in the base saddles. The passage is 4.2 mm wide, with **1.8 mm height at the bottom**, smoothly tapering to the original 1.3 mm clearance at the side entrances. The extra 0.5 mm is removed from the lower wall of the channel; the cradle roof and bridge span are unchanged. At the defaults, 5.3 mm of material remains below each conduit channel and 6.35 mm below the RISER channel. The top openings are accessible with the box open.
2. Lay the RISER jacket in the inlet saddle and seat its cut end against the stop, 14 mm inside the inlet. The bore retains its normal clearance and stays straight up to the stop, without the former inside-end flare. The 2 mm-long extension passes only the stripped fibres through an ellipse 3 mm smaller on each axis, based on the specified 1.5 mm jacket thickness. Its inside face is at Y=16 mm, leaving 67 mm before the divider nose. Route continuous fibres gently to the two outlets. The box does not prescribe a fibre bend radius or provide a splice holder.
3. Seat the conduits in the two outlet saddles with their cut ends against the internal stops (14 mm insertion). Each neck has one shallow, rounded rib, so there is no assumed corrugation pitch. Rotate or shift the conduit to let the rib engage a valley if its dimensions allow it. The measured diameter alone does not establish the correct rib engagement.
4. Tighten the straps only enough to retain the jackets without deformation. Place each tie head above its cable, aligned with the matching lid pocket. The head pockets now have a **9 × 8 mm rectangular opening**, with **5 mm headroom above the cable crown**. Each cut extends all the way to the joint plane, so the curved neck cannot leave a constricting lip. The original 4.2 mm strap channels remain sized for nominal 3.6 mm ties. Confirm the head fits your actual tie; these dimensions are clearances, not a tie-head specification.
5. Keep fibres beside the divider and clear of the shell rim and screw bosses. Fit the new lid and fasten **three Ø3 mm countersunk self-tapping screws**. Start with **3 × 25 mm**. The lid has 3.3 mm clearance holes and 6.6 mm / 90° countersinks; the base has 2.4 mm blind pilots, 12 mm deep. At nominal screw length the base engagement is approximately 9 mm at the default height (8–10 mm over the supported height range). Verify the real screw head, point and thread before tightening. There are no nuts or M3 machine threads.

The closed shell faces are positive stops. The rounded RISER rib follows the nominal 13.2 × 13.7 mm envelope, with approximately 0.2 mm radial clearance away from the rib. It does not intentionally crush the cable jacket. The conduit rib has a nominal 15.1 mm tip diameter at the 15.8 mm default, or 0.35 mm radial interference with the crest envelope. Total rib height from the surrounding bore wall is 0.55 mm (0.20 mm bore clearance plus 0.35 mm interference); axial width remains 1.4 mm. Verify engagement with the actual conduit valleys.

## Printing

Print both halves **with their flat outside face on the bed and open side up**, exactly as exported. The countersinks are on the bed-facing side of the lid; the base pilots open upwards. Use the slicer preview to check the short bridges over the 4.2 mm-wide ZIP channels. Supports inside the tie passages would be difficult to remove.

For the rack version, start with **0.2 mm layers and at least six walls**. The ears must remain fused with the base in the slicer; do not split them into separate parts. Confirm screw fit and tie threading on one sample before producing more. The design was refined through physical fit prototypes. Pull-out strength and long-term material behaviour have not been quantified. The enclosure is not a sealed or rated junction box.

## Fibre handling

Use the particular cable/fibre manufacturer's minimum bend-radius and clamping limits. These cannot be inferred from fibre count or jacket diameter. Avoid sharp bends at the jacket transition and cut ends of the conduit. Do not transfer the weight of a hanging RISER cable into this printed box.

Manufacturer references: [Corning cable handling and bend-radius guidance](https://www.corning.com/catalog/coc/documents/standard-recommended-procedures/005-010.pdf), [Prysmian general installation considerations](https://na.prysmian.com/sites/na.prysmian.com/files/media/documents/Install%2002%20General%20Optical%20Fiber%20Cable%20Installation%20Considerations%2006_29_16.pdf). These references do not validate this enclosure.

## Files

- `STL/RISER_splitter_base_v17.stl` — lower half with rack ears on the left (default).
- `STL/RISER_splitter_base_right_v17.stl` — lower half with rack ears on the right.
- `STL/RISER_splitter_lid_v17.stl` — upper half, countersinks and tie-head pockets.
- `Riser_Cable_Splitter.scad` — independent parametric model; choose a part, render, then export STL.
- `index.html` and `configurator.js` — online/offline browser configurator with embedded CAD runtime and default meshes.
- `dimensions.json` — dimensions and mesh checks for the default geometry.

Original enclosure design for this project. No part of the rebar-cap or DIN-rail geometry is used.

## Geometry checks

Revision 17 adds a 50 mm-long straight section between the RISER neck and the divider. Overall length is 122 mm. The RISER neck ends at Y=16 mm and the divider nose starts at Y=83 mm, giving 67 mm of open routing space (previously 17 mm). The divider, outlet funnels, conduit necks and outlet-side screw move together by 50 mm. The inlet keeps its previous position. Both rack mounting ears move 25 mm towards the outlets to centre them on the new body; their 44.45 mm pitch is unchanged.

Conduit retention ribs remain 0.55 mm high from the surrounding bore wall, with a 15.1 mm tip diameter at the default 15.8 mm conduit outside diameter and a 1.4 mm axial width. Wall, floor and lid thicknesses are unchanged. The lid is common to the left and right rack variants; the shorter revision 16 lid does not fit this extended base.

Geometry and export checks are recorded in `validation.json`. Revision 17 was accepted for publication. No quantified load or pull-out test has been recorded.

## Third-party runtime

The browser CAD engine is the unmodified OpenSCAD WebAssembly release 2022.03.20. Its licence and source links are in [third-party/README.md](third-party/README.md). The enclosure is an original design; no distribution licence for the design has been selected yet.
