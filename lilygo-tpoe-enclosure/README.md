# LilyGO T-PoE Pro DIN enclosure — fit prototype v1

**[Open the browser configurator](https://oliveres.github.io/3D/lilygo-tpoe-enclosure/)** · **[Download the complete package](LilyGO_TPoE_Pro_Enclosure_v1.zip)**

An edge-on enclosure for the LilyGO T-PoE Pro, with an integrated TS35 DIN rail clip, a removable lid and a replaceable connector panel. Ethernet, USB-C and the terminal blocks share **one 75.20 × 18.80 mm opening**. There are no partitions between connectors and no USB opening in the lid.

This is the first enclosure prototype. The PCB mounting centres come from the official DXF; complete component and cable clearance must still be checked on a physical board.

## Files and controls

Open `index.html` directly in a browser. It works offline, including the 3D preview and STL export. Choose connectors **forward**, **up** or **down** and download the body, lid and connector panel. The lid and panel are interchangeable between the three body orientations.

The `STL` folder contains all three body variants and one common lid and panel at the default rail settings. Print **one body**, **one lid** and **one panel**. Every supplied or browser-generated STL is already in its intended print orientation.

`LilyGO_TPoE_Pro_Enclosure.scad` is the editable OpenSCAD model. Set `part` to `body`, `lid` or `panel`, choose `connector_direction`, render and export STL. `part="assembly"` is for inspection; export the parts separately for printing.

| Parameter | Default | Range / meaning |
| --- | --- | --- |
| Connector direction | Forward | Up, down or forward relative to the cabinet |
| DIN rail width allowance | 0.00 mm | −0.50 to +0.50 mm, added to 35.75 mm stop spacing |
| DIN rail sheet thickness | 1.00 mm | 0.80 to 2.00 mm; groove adds 0.20 mm clearance |

The established DIN clip retains a 1.40 mm U spring wall and a 0.40 mm support-to-latch gap. Default retaining-tip gap is 31.80 mm. Rail settings affect the clip, not the case or PCB hole positions.

## Dimensions

| Feature | Dimension |
| --- | --- |
| PCB outline used | 95.0917 × 86.0498 mm |
| Assumed PCB thickness | 1.60 mm |
| Floor / PCB stand-offs | 3.00 / 4.00 mm |
| Side walls / lid | 2.40 / 2.40 mm |
| Panel thickness | 2.00 mm |
| Panel sliding clearance | 0.20 mm per side |
| Shared connector opening | 75.20 × 18.80 mm |
| Forward enclosure, assembled | 31.00 × 104.65 × 118.89 mm |
| Up/down enclosure, assembled | 31.00 × 101.69 × 115.55 mm |

Assembled dimensions are **along the DIN rail × cabinet height × outward depth**, including the clip and lid fastener towers, excluding connectors and cables. `dimensions.json` records the detailed geometry. `reference/mounting_dimensions.png` labels the PCB holes; `reference/dimensions.json` preserves their individual coordinates rather than forcing an exact rectangular pitch.

## Hardware and assembly

- Four **M2.5 × 12 mm countersunk screws** and four plain M2.5 nuts for the PCB. Check the actual board, nut thickness and screw projection before final assembly.
- Four **M3 × 8 mm countersunk screws** and four plain M3 nuts for the lid. The pockets are for ordinary nuts, not taller locking nuts.

1. Remove detachable terminal plugs and cables. Place the M2.5 screws through the four base countersinks from the outside.
2. Lower the PCB onto the four stand-offs, with all connectors toward the open edge, and fit the M2.5 nuts. Tighten gently without bending the PCB.
3. Slide the connector panel into its grooves from the open lid side. Its large opening goes over the connector row. The solid fixed connector bodies are modelled behind the panel; the detachable plugs pass through the opening.
4. Place the four M3 nuts in the open hexagonal pockets in the external towers.
5. Fit the lid, engage its locating ribs and fasten it with the four M3 countersunk screws. The lid retains the connector panel.
6. Fit to the DIN rail using the fixed hook first, then the flexible latch. For removal, release the latch using its screwdriver feature.

The board, screws, nuts, cables and connectors shown as reference geometry are not included in the printed parts.

## Printing

Use the exported orientation:

- **Body:** broad flat rear face on the bed; the DIN spring profile lies in the print layers.
- **Lid:** outer face on the bed; locating ribs face upward.
- **Panel:** flat on its broad face.

Starting settings used for slicing checks: Bambu Lab X1 Carbon, 0.4 mm nozzle, 0.20 mm layers, six walls, 60% gyroid infill, supports disabled. Choose material and temperatures for your printer and cabinet conditions. The panel is small and can be printed first to check connector access.

All three body orientations were sliced successfully. With the Generic PLA profile, the complete forward body, lid and panel fit on one plate and are estimated at **3 h 7 min / 100 g**. These are slicer estimates, not a completed physical print.

Ventilation slots are provided in the floor and lid. The shared connector opening is open to the surroundings; this design does not provide a sealed enclosure.

## Basis and limits of the model

The official DXF is a **2D drawing**, not a full 3D electronics model. It establishes the PCB outline, four mounting holes and connector footprint locations. USB-C facing the same direction as Ethernet was confirmed on the user's actual board.

The Ethernet body reference uses the HanRun HR913129A drawing: approximately 21.30 × 16.04 × 13.50 mm. Terminal block pin pitch and basic header dimensions are supported by the HT396R drawing. The orange wireframe in the viewer is simplified: removable terminal plug dimensions, USB housing, assumed 1.60 mm PCB thickness and the envelope of other components are not a manufacturer-verified 3D assembly. They are excluded from every STL.

Mechanical validation covers closed meshes, part clearances, the modelled board/component envelopes, panel insertion, retained DIN spring geometry, browser exports and OpenSCAD exports. It does not replace the first physical fit and thermal checks with the actual hardware.

## Sources and credits

- [Official LilyGO T-PoE Pro DXF](https://github.com/Xinyuan-LilyGO/LilyGO-T-ETH-Series/blob/master/shell/T-POE-Pro.DXF)
- [LilyGO T-PoE Pro product page](https://lilygo.cc/products/t-poe-pro)
- [HanRun HR913129A manufacturer drawing via LCSC](https://item.szlcsc.com/datasheet/HR913129A/71396.html)
- [HT396R-3.96 drawing via DigiKey](https://media.digikey.com/pdf/Data%20Sheets/Reliance%20North%20America/HT396R-3.96.pdf)
- DIN mechanism inspiration: [Catatat / PlasticXYZ — DIN rail clip side mount](https://www.printables.com/model/1753870-din-rail-clip-side-mount) and [kc2zgu / marauder156 — Adjustable DIN rail clip](https://www.printables.com/model/556742-adjustable-din-rail-clip-freecad).

Independent prototype; not an official LilyGO enclosure.
