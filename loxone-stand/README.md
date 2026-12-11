# Loxone tabletop stand — M24 ballast prototype v7

Two separate pockets accept one metal M24 nut each **from the underside**. Both outside side faces are closed. The nuts remain vertical, with their threaded axes running across the stand. The middle chamber is reserved for the power cable. The original mounting face and overall dimensions are retained. The rear cable outlet now has an integral L-shaped support, and the two lower front/rear rounds are replaced by 45° chamfers.

**[Open the interactive 3D preview](https://oliveres.github.io/3D/loxone-stand/)** · [Download the complete package](Loxone_Tabletop_Stand_v7.zip)

Open `index.html` for the offline 3D preview. The part selector includes a cross-section through both pockets and the central cable chamber, plus a cropped detail of the rear cable outlet. Orange nut outlines are reference geometry only, excluded from printable STL files.

## Cable retention and lower edges — v7

Viewed **from behind**, the support starts at the left wall and leaves a **2.5 mm gap at the right**. The bottom arm is **1.5 mm high**, and the end lip adds **1.5 mm** (3 mm total). The lip is 1.5 mm wide. The arm and lip are both **15 mm deep**, ending **0.2 mm before the cover recess** (0.375 mm before the actual v5 cover edge). The outside end remains set 1.2 mm inside the rear edge so the full thickness stays clear of the outer chamfer.

The existing outlet is 6 mm high, leaving 4.5 mm above the arm and 3 mm above the lip. The retainer is integral with the stand and does not overlap the chamber cover. Feed the cable through the side opening and seat it above the support. Physical fit and retention still need to be checked with the actual cable.

Both lower front and rear transitions have straight **45° chamfers with 1.2 mm legs**, replacing their 1.2 mm rounds. These avoid the rounded transition in the user's inverted print orientation. All other rounds and the bottom-loading M24 pockets remain unchanged.

The **v5 cover is unchanged and remains compatible**. Only the stand needs to be reprinted.

## Hardware and dimensions

Use **two regular M24 hex nuts** with a maximum **36 mm across flats** and **21.5 mm axial thickness**. Plain steel or stainless steel nuts may be used. The pockets accept both the taller ISO 4032 version (up to 21.5 mm) and DIN 934 (up to 19 mm). They are not designed for flange nuts, coupling nuts or nylon locknuts.

Dimensions are based on [Böllhoff ISO 4032](https://eshop.boellhoff.de/out/media/pdf/ISO_4032_Edelstahl_A4___de.pdf) and [Würth DIN 934 M24](https://eshop.wuerth.de/Sechskantmutter-DIN-934-Edelstahl-A2-blank-MU-6KT-DIN934-A2-SW36-M24/032224.sku/de/DE/EUR/).

| Feature | Dimension |
| --- | --- |
| Stand width × depth × height | 84.4 × 89.4 × 79.4973 mm |
| Original face inclination | 60.4° |
| Original mounting-hole pitch | 60 mm |
| Nut pocket across flats | 36.30 mm |
| Nut pocket axial width | 21.80 mm |
| Nut centre, depth from front / height above base | 53.5 / 19 mm |
| Mouth lead-in | 0.30 mm over the bottom 0.60 mm |
| Central chamber, lower width × depth × height | 28.8 × 40 × 30 mm |
| Minimum wall between chamber and each nut pocket | 2.60 mm |
| Minimum clearance from pocket to mounting pilot bore | 6.12 mm |
| Minimum outer side-wall thickness at the bottom mouth | 2.50 mm |
| Original main cable-route diameter | 14 mm |

The central chamber is 28.8 mm wide (reduced from 35 mm in v4) to retain solid outer side walls around the bottom-loading pockets. Its tapered upper section, depth and height remain; the rear cable outlet and original main route are retained. The chamber remains open from the bottom. Its unchanged v5 cover is **29.05 × 45.65 × 3 mm**; the previous wider covers do not fit. The cover rests mainly on the original 3 mm front and rear ledges.

## Assembly and fit

1. Measure the actual nuts, especially their width across flats and thickness.
2. Turn the stand upside down and slide one nut into each pocket through the bottom. Keep the nut vertical; its threaded bore points across the stand. The maximum-size nut has 0.15 mm nominal clearance per flat and 0.30 mm depth clearance. Standard manufacturing tolerances can make a particular nut looser. This is a glue-fit prototype, not a guaranteed interference fit.
3. Secure each nut with adhesive suitable for the chosen printed plastic and metal. Keep adhesive inside the nut pockets and away from the cable chamber. Seat the nut fully before the adhesive sets.
4. Route the power cable through the separate centre space and fit the revised cover if wanted. Use the existing mounting bracket and screw arrangement for the device.

The pockets are open on the bottom and need adhesive to retain the nuts. The central cable cover does not retain the nuts. Digital checks confirm the complete upward insertion path is clear, including the full unchamfered maximum nut envelope. The pockets do not open through the outer side walls.

## Printing

- `STL/Loxone_stand_M24_v7.stl` is exported with its flat base at Z = 0. The new lower chamfers replace the rounded overhangs when using the inverted orientation; inspect the other overhangs in your chosen slicer orientation.
- Print `STL/Loxone_cable_cover_v5.stl` flat, as exported.
- The new bottom-loading pockets have 45° peaked roofs. They add no wide flat ceiling over the nut. Existing details such as screw pilots and the centre-chamber roof still need normal slicer inspection.
- The preview's cutaway, cropped cable detail and orange reference nuts are inspection-only and are not printable parts.

Both exported parts are watertight, consistently oriented, single connected solids. The original outside STL bounds are preserved. Pocket-to-chamber, vent, screw and closed side-wall separations were checked in CAD; see `validation.json`. A physical fit, adhesive-retention and stability test has not yet been performed.

## Editable model

`Loxone_Stand_M24_v7.scad` contains the complete OpenSCAD model. Export `part="stand"` or `part="cover"`. Nut size, pocket clearance and chamber dimensions are named parameters; only the supplied default combination has been validated. A 2.5 mm minimum separating-wall assertion prevents excessively deep pockets.

The recovered source identified Touch Pure Air / Touch Pure Flex Air / NFC Code Touch Air, while this project is referred to as the Touch Pure Display stand. This revision preserves that mounting geometry; it does not independently establish compatibility with another device variant. Independent prototype, no Loxone endorsement.
