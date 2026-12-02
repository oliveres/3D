# Universal four-hole DIN rail adapter — prototype v2

An open H-shaped mounting frame for devices with four holes on a rectangular footprint. Two separate DIN clips attach it to a TS35 rail. The clip is identical to the accepted 27 mm v5 clip in the MEGA fuse and SmartShunt projects.

**[Open the browser configurator](https://oliveres.github.io/3D/universal-din/)**, or open the downloaded `index.html` in a browser. It works offline and exports the selected dimensions directly as STL. Alternatively, open `Universal_DIN_Holder.scad` in OpenSCAD and use its Customizer.

## Parameters

| Parameter | Default | Range / choices |
|---|---:|---|
| A — hole-centre pitch along the DIN rail, X | 98.8 mm | 50–200 mm |
| B — hole-centre pitch across the DIN rail, Y | 84.2 mm | 60–200 mm |
| Device mounting screws | M3 | M3, M4, M5, M6 |
| DIN rail width allowance | 0 mm | −0.5 to +0.5 mm |
| DIN rail sheet thickness | 1 mm | 0.8–2 mm |

A and B are centre-to-centre distances, not the overall device dimensions. Both change symmetrically around the centre of the rail. Holes, nut pockets and clip geometry retain their dimensions. The two clip centres are A − 12 mm apart.

The supplied Orion-Tr 110–120 W isolated drawing specifies 98.8 × 84.2 mm pitch, Ø3.8 mm mounting holes and a 114 × 100.2 × 46.8 mm envelope. M3 screws are used for this preset. Other models need their own measured mounting pattern and appropriate screw size.

## Parts and fasteners

- Print **one mounting frame** and **two identical DIN clips**.
- Join the frame to the clips with **four M4 × 12 countersunk screws, 90° (DIN 7991 or ISO 10642)** and **four standard plain M4 nuts**. Nyloc nuts do not fit these pockets. Countersunk screw length includes the head.
- Mount the device with **four screws and four matching plain hex nuts** of the selected size. Add washers if appropriate for the device's mounting feet.

| Selection | Frame through hole | Nut pocket, across flats | Nut pocket depth | Plate thickness | Plastic above pocket |
|---|---:|---:|---:|---:|---:|
| M3 | 3.4 mm | 5.8 mm | 2.65 mm | 4.5 mm | 1.85 mm |
| M4 | 4.5 mm | 7.3 mm | 3.45 mm | 5.5 mm | 2.05 mm |
| M5 | 5.5 mm | 8.3 mm | 4.25 mm | 6.5 mm | 2.25 mm |
| M6 | 6.6 mm | 10.3 mm | 5.25 mm | 7.5 mm | 2.25 mm |

The plate thickness now follows the selected device nut. The default M3 frame is 4.5 mm thick instead of 8 mm, and the passage through the material above each mounting nut is 1.85 mm instead of 5.35 mm. Nut pocket sizes and A/B hole pitches are retained.

The four clip screw seats use a Ø4.5 mm through hole and a 90° cone opening to Ø9.4 mm. Its narrow end is 11.35 mm in front of the rail face, and its wide end is at 13.80 mm. A straight access bore continues to the front face. This leaves the heads recessed, allows both common M4 head diameters and keeps the same M4 × 12 assembly screw length for all four device-screw variants. There is no flat counterbore ceiling to bridge during printing.

Screw length depends on the mounting feet and washers. Allow for their thickness, the plastic above the nut pocket and full engagement through the nut. The screw tip should remain recessed above the back of the frame. The pockets have 0.30 mm added across flats and 0.25 mm added depth relative to the nominal plain nut dimensions used in this model.

## Assembly

1. Insert the four device nuts into the back of the frame. Fit the M4 nuts into the backs of both clips.
2. Attach both clips to the frame with the four countersunk M4 × 12 screws from the front. Align their fixed hooks and spring hooks the same way.
3. Fasten the device through its mounting feet into the frame's captive nuts.
4. Engage the fixed hooks on the rail, then latch both spring hooks. Confirm that both are fully engaged. For removal, release both spring clips while supporting the device.

## Geometry and printing

The default M3 frame is **113.8 × 99.2 × 9.0 mm**, including the clip contact pads. The assembled printed adapter is **113.8 × 99.2 × 19.2 mm** at the default rail fit. The device mounting plane is **15.0 mm in front of the rail face**, 3.5 mm closer than in v1. Selecting M4, M5 or M6 puts that plane at 16, 17 or 18 mm, respectively. The underside remains at 10.5 mm, leaving 0.8 mm static clearance above the U springs. Clip contact faces remain 27 × 22 mm, with the M4 holes subtracted.

All STL files are oriented for printing:

- Frame: flat device seating face down, nut pockets and clip contact pads upwards. The clip countersinks start as wide openings and gradually narrow at 45°; the device nut pockets widen upwards. Neither creates a horizontal ceiling above a recess.
- Clips: on their sides, as in the preceding projects.

Starting settings: 0.4 mm nozzle, 0.2 mm layers, 6 walls, 60% gyroid, Arachne, supports off. The maximum frame size within the configured A/B range is 215 × 215 mm; print the clips on a separate plate if needed. In OpenSCAD, export the frame and clip separately; `layout` is a visual print layout, not an automatic plate packer.

Digital checks passed for 24 frame configurations and three rail-fit settings, including a check for unsupported ceilings in the printing orientation. Five independent CAD rebuilds agreed with the browser exports; default and minimum-size M6 OpenSCAD exports also agreed. The default frame plus two clips sliced without warnings and with supports disabled in Bambu Studio for X1 Carbon / 0.4 mm. The sample PLA profile estimated about **1 h 51 min and 46 g**, compared with 2 h 24 min and 60 g for v1. This is a slicing estimate, not a completed print.

This is a first fit prototype. Verify actual device fit, screw length, access to both release tabs and cable clearance before refining the design. Physical load capacity and performance at operating temperature have not been tested.

## Sources and credits

- [Victron Orion-Small Rev01 dimension drawing](https://www.victronenergy.com/upload/documents/Orion-Tr-110W-120W-Isolated.PDF).
- Countersunk screw references: [M4 × 12 DIN 7991](https://www.accu.co.uk/countersunk-socket-head-screws/495099-SSK-M4-12-10-9-Z), [Bossard DIN 7991 dimensions](https://bossard-embedded.partcommunity.com/3d-cad-models/bn-2110-hex-socket-flat-countersunk-head-screws-fully-threaded-din-7991-iso-10642-stainless-steel-a2-blackened-bossard-catalog?info=bossard%2F01%2F01_100%2F01_100_100%2F01_100_100_10%2Fbn_616_2110_4719%2Fbn_2110.prj), and [Bossard ISO 10642 drawing](https://www.tme.eu/Document/8ccf0396b9d8180afe969e47af892318/BN_2104_1_Bossard_1.pdf).
- DIN clip mechanism references: [Catatat / PlasticXYZ — side-mount clip](https://www.printables.com/model/1753870-din-rail-clip-side-mount) and [kc2zgu / marauder156 — adjustable clip](https://www.printables.com/model/556742-adjustable-din-rail-clip-freecad).

Independent adapter design; no Victron endorsement. No distribution licence for the design has been selected yet.

## Download package

`Universal_DIN_Holder_v2.zip` includes the browser configurator, parametric OpenSCAD source, default STL frame and clip, dimensions, and digital validation reports. Print the clip STL twice. The default frame uses A = 98.8 mm, B = 84.2 mm and M3 device screws; use the configurator for other rectangular mounting patterns. The frame-to-clip connection always uses countersunk M4 screws.
