# DIN rail adapter for Victron SmartShunt 300A

**[Open the browser configurator](https://oliveres.github.io/3D/smartshunt/)** · **[Download the complete package](SmartShunt_300A_DIN_Holder_v1.zip)**

First fit prototype for **SHU050130050**, mounted vertically across a 35 mm DIN rail. The carrier uses the same 27 mm DIN clip v5 as the MEGA fuse holder, including its 1.40 mm U spring. An existing clip v5 can be reused.

Open `index.html` in a browser for the assembly, exploded and profile views. The optional wireframe shows the nominal SmartShunt envelope and mounting foot only; it is not a detailed device model and is excluded from STL exports. The viewer and exports work offline.

## Dimensions

Based on the [official Victron drawing, Rev-00](https://www.victronenergy.com/upload/documents/Dimension-Drawing-SmartShunt-300A.pdf):

- M6 mounting-hole centres: **100.8 ±1 mm**; holes Ø6.5 mm.
- Nominal shunt length: **120 mm**; mounting foot width 16 mm and thickness 9 mm.
- Nominal device envelope: **43.7 × 120 × 44 mm**, including the original terminal hardware; the 44 mm dimension is 35 + 9 mm in the drawing.
- The device's **M8 electrical terminals** are separate from the **M6 mechanical mounting bolts**.

The adapter has a 27 × 120 mm plan envelope and a mounting plane 14.5 mm in front of the rail face. Both mounting bolts can slide ±0.5 mm in captive-head slots, giving a 99.8–101.8 mm pitch range. The straight pocket flats prevent the heads turning. Slot width/length: 6.6 × 7.6 mm. Head pockets: 10.35 mm across flats, 5.50 mm deep, with a 2.50 mm wall under the mounting foot.

Nominal holder depth is 18.7 mm from the back of the DIN hooks. Including the shunt's drawing envelope, the assembly is approximately **49.2 × 120 × 62.7 mm**. The electronics project sideways from the mounting axis; this explains the larger combined width. Depth from the rail face is 58.5 mm before cable lugs and additional terminal hardware. Leave room for connectors and cable bends.

The underside clears the U spring by 0.80 mm. The clip/carrier contact footprint is 27 × 22 mm. Rail allowance (−0.50 to +0.50 mm) and sheet thickness (0.80 to 2.00 mm) affect only the DIN clip. Defaults: 35.75 mm rail-stop spacing, 31.80 mm retaining-tip gap and 1.20 mm grooves for 1.00 mm rail sheet.

## Assembly

1. Insert two **M6 hex-head bolts, 10 mm across flats**, into the rear pockets. **M6 × 20** is a starting length for the drawing's 9 mm feet, ordinary washers and nuts; check the actual stack and thread projection.
2. Insert two plain M4 nuts into the rear of the DIN clip.
3. Join the carrier and clip using **two M4 × 8 DIN 912 socket-head screws** from the carrier front. The heads remain below the shunt mounting plane.
4. Fit the shunt over the M6 bolts, use the small slot travel to align its holes, and secure its mounting feet with washers and M6 nuts.
5. Engage the fixed DIN hook and press the spring side onto the rail. Use the existing screwdriver notch to release it.

The carrier is a new mechanical prototype. Check the actual shunt fit, connector access and retention with the real cables before final installation. No new load rating is established by the digital checks.

## Printing

The supplied STL files already have the intended orientation:

- **DIN_clip_27mm_v5.stl**: on its side, 27 mm print height, keeping spring bending within the layer plane.
- **SmartShunt_300A_carrier_v1.stl**: flat mounting face on the bed, rear pockets facing up, 8.5 mm print height.

Starting settings: 0.4 mm nozzle, 0.2 mm layers, Arachne, 6 walls, 60% gyroid, supports off. Remove any brim strands from the spring gap. The two parts intentionally use different print orientations.

## Credits

The DIN mechanism derives from the preceding project, inspired by [Catatat / PlasticXYZ](https://www.printables.com/model/1753870-din-rail-clip-side-mount) and [kc2zgu / marauder156](https://www.printables.com/model/556742-adjustable-din-rail-clip-freecad), identified during development as CC BY 4.0 references. Preserve attribution when sharing. No distribution licence for this new adapter has been selected. CAD and viewer development used AI assistance. Product names identify compatibility; this is an independent adapter without Victron endorsement.

## Download package

The package includes the offline browser configurator, default STL and STEP parts, dimensions, digital validation results, assembly images and these instructions. Rail-fit changes are available in the browser; STEP files represent the default dimensions.
