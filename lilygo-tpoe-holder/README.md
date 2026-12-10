# LilyGO T-PoE Pro DIN rail holder — prototype v1

**[Open the browser configurator](https://oliveres.github.io/3D/lilygo-tpoe-holder/)** · **[Download the complete package](LilyGO_TPoE_Pro_DIN_Holder_v1.zip)**

An edge-on holder: the PCB plane is perpendicular to the mounting plane of a TS35 DIN rail. The 27 mm wide DIN clip, open frame and four PCB stand-offs are printed as a single part.

Open `index.html` in a browser; no server or internet connection is required. Choose **Forward**, **Up** or **Down** for the common connector edge, adjust the rail fit if needed, then download the STL. The same parameters are available in `LilyGO_TPoE_Pro_DIN_Holder.scad` through OpenSCAD Customizer.

| Parameter | Default | Range |
| --- | --- | --- |
| Connector direction | Forward | Forward / Up / Down |
| DIN rail width allowance | 0 mm | −0.5 to +0.5 mm |
| DIN rail sheet thickness | 1 mm | 0.8 to 2 mm |

Default rail stop spacing is **35.75 mm**; allowance changes it symmetrically. Each sheet groove adds 0.20 mm clearance. Retaining-tip gap is 31.80 mm and support-to-latch gap is 0.40 mm at default settings. The U spring has the accepted **1.40 mm** wall profile from the previous projects. This integrated clip has no unused carrier assembly holes.

## PCB fit

The [manufacturer's DXF](https://github.com/Xinyuan-LilyGO/LilyGO-T-ETH-Series/blob/master/shell/T-POE-Pro.DXF) supplies four **Ø3 mm** mounting holes. Their spacing is approximately **89.9 × 80.9 mm**. They do not form a perfectly exact rectangle in the DXF: this holder preserves the four individual centres. See `reference/mounting_dimensions.png`, `reference/dimensions.json` and the original DXF copy.

The DXF outline extents are approximately **95.09 × 86.05 mm**. The [product page](https://lilygo.cc/products/t-poe-pro) gives **104 × 86 × 18 mm** overall, including protruding connectors. Do not substitute measurements from the smaller T-Internet-POE / T-ETH-POE boards.

The frame is 3 mm thick. Four Ø5 mm stand-offs add a 4 mm space behind the PCB. The nearest board edge is 16 mm from the DIN rail face. PCB thickness is assumed to be 1.6 mm for hardware selection and the reference drawing; it was not specified by the DXF. Orange lines in the preview are an approximate envelope and a connector-direction indicator, not a detailed model of the electronics. They are excluded from STL exports.

| Orientation | Printed holder, along rail × height × depth | Approx. device depth from rail face |
| --- | --- | --- |
| Forward | 27 × 89.44 × 117.10 mm | 120 mm |
| Up | 27 × 98.44 × 108.04 mm | 102 mm |
| Down | 27 × 98.44 × 107.86 mm | 102 mm |

The device depth column excludes mating plugs and cable bends. Holder depth includes the rear hooks. Changes to sheet thickness affect the hook depth.

## Hardware and assembly

- 4 × M2.5 countersunk screws, 90° head. **M2.5 × 12** is a starting length; check the actual board thickness and nut/washer stack.
- 4 × plain M2.5 nuts; suitable small washers where they clear components.
- Printed shaft clearance is 2.9 mm. The rear countersinks are 6 mm at the opening and 1.55 mm deep.

1. Insert the screws from the flat rear face of the frame.
2. Seat the board on all four stand-offs and add nuts on the component side. Do not force a board onto misaligned holes. The component layout and PCB underside have not been physically checked against this prototype.
3. Hook the fixed DIN jaw onto one lip, then engage the spring jaw on the other lip. Use the release notch when removing it.

## Printing

The STL files and default OpenSCAD output are already oriented with the **flat frame back on the bed**, so the U spring lies in the print layers. Do not stand the frame upright in the slicer.

Starting settings: X1 Carbon, 0.4 mm nozzle, 0.2 mm layers, 6 walls, 60% gyroid, supports off. Countersinks narrow at 45° as the print rises. The root gussets taper above their bed-supported section. Bambu Studio 2.7 sliced all three defaults with supports off and no reported warnings: approximately 55–56 minutes and 23 g PLA per holder. All 27 sampled browser parameter combinations form one closed mesh; native CAD and OpenSCAD exports were also checked. See `validation.json`.

This is a mechanical fit prototype; physical PCB fit and retention still need a test print.

## Sources and credits

PCB geometry: LilyGO's T-POE-Pro.DXF, retrieved 2026-09-26; source SHA-256 and unrounded coordinates are in `reference/dimensions.json`.

DIN spring mechanism inspired by [Catatat / PlasticXYZ](https://www.printables.com/model/1753870-din-rail-clip-side-mount) and [kc2zgu / marauder156](https://www.printables.com/model/556742-adjustable-din-rail-clip-freecad), then refined through the preceding physical DIN-holder tests. Independent holder design; no LilyGO endorsement. The source and browser configurator are published in oliveres/3D. Physical fit testing remains outstanding.
