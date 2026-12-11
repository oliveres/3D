# 3D models & browser tools

3D-printable models, editable CAD sources and browser configurators.

**[Open the tools website](https://oliveres.github.io/3D/)**

## Projects

| Project | Browser tool | Files and guide |
|---|---|---|
| DIN rail distribution stud — M6 / M8 / M10 | [Open configurator](https://oliveres.github.io/3D/din-rail/) | [Project folder](din-rail/) |
| DIN rail MEGA fuse holder — 2 × M8, 50.8 mm pitch | [Open configurator](https://oliveres.github.io/3D/mega-fuse/) | [Project folder](mega-fuse/) |
| Universal DIN rail adapter — Victron Orion / four-hole mounting | [Open configurator](https://oliveres.github.io/3D/universal-din/) | [Project folder](universal-din/) |
| DIN rail SmartShunt 300A holder | [Open configurator](https://oliveres.github.io/3D/smartshunt/) | [Project folder](smartshunt/) |
| LilyGO T-PoE Pro DIN holder | [Open configurator](https://oliveres.github.io/3D/lilygo-tpoe-holder/) | [Project folder](lilygo-tpoe-holder/) |
| LilyGO T-PoE Pro DIN enclosure | [Open configurator](https://oliveres.github.io/3D/lilygo-tpoe-enclosure/) | [Project folder](lilygo-tpoe-enclosure/) |
| Parametric rebar cap — 6 / 8 / 10 / 12 mm | [Open configurator](https://oliveres.github.io/3D/rebar-cap/) | [Project folder](rebar-cap/) |
| RISER cable breakout box — one oval inlet, two conduit outlets | [Open configurator](https://oliveres.github.io/3D/riser-splitter/) | [Project folder](riser-splitter/) |
| Loxone tabletop stand — two bottom-loading M24 ballast pockets | [Open 3D preview](https://oliveres.github.io/3D/loxone-stand/) | [Project folder](loxone-stand/) |

The DIN rail project provides a common-potential connection point for cable lugs, for example in Victron Energy systems. The separate MEGA fuse project mounts a fuse vertically across the rail on a compact 27 mm carrier. Both packages include printable STL files, STEP models, an OpenSCAD source, a Bambu Studio project and printing instructions.

Both projects use extended retaining lips and a U spring with 1.40 mm walls. The spring is thickened outwards by 0.20 mm, and its release-notch shoulder is removed. The inner spring opening, retaining-tip gap, rail registration faces and fuse carrier remain unchanged by this spring update.

The rebar cap project includes a browser configurator, four STL variants and a self-contained OpenSCAD model. Defaults are an 8 mm bar, 3 mm base and 28 mm head. It is an **untested fit prototype, not impact-rated impalement protection**. See its [printing notes](rebar-cap/README.md) and [CC BY-NC 4.0 attribution](rebar-cap/LICENSE.txt).

The universal DIN adapter is an open four-hole frame with adjustable A/B pitches and M3–M6 device fasteners. Its Orion-Tr 110–120 W preset uses A = 98.8 mm and B = 84.2 mm. The thinner v2 frame joins two DIN clips with countersunk M4 screws. It remains a fit prototype; see its assembly and printing notes.

The RISER breakout box routes continuous fibres without splices. Its package includes left and right rack-mount bases, one common lid, the parametric OpenSCAD source and an online/offline browser configurator. Revision 17 extends the default dimensions to 46 × 32 × 122 mm, providing 67 mm between the RISER neck and divider. The rack ears remain 44.45 mm apart and are centred on the longer body. The inlet is 13.2 × 13.7 mm and the conduits are Ø15.8 / 10.5 mm. Custom dimensions are generated entirely in the browser.

The SmartShunt 300A adapter provides a 100.8 mm M6 mounting pattern on a separate carrier. The LilyGO T-PoE Pro projects provide either an open PCB frame or a ventilated enclosure with a lid and one shared connector opening. Both LilyGO tools offer forward, up and down connector directions. All three tools support rail-fit adjustment, work offline, and include printable STL files and assembly instructions. They remain fit prototypes pending physical checks.

The Loxone tabletop stand includes two bottom-loading pockets for real M24 ballast nuts, closed outer side walls and a separate 28.8 mm cable chamber. Its v7 package adds a 15 mm L-shaped cable retainer with a 2.5 mm side gap and 45° lower front/rear chamfers. It includes the updated stand, unchanged compatible v5 cover, editable OpenSCAD source and an offline 3D preview with cross-section, cable outlet detail and optional nut references. See the project guide for mounting compatibility, printing and adhesive-fit notes.

## One Pages site, multiple tools

GitHub Pages publishes the root of the `main` branch. `.nojekyll` keeps the site as plain static files; no build system is needed.

Every tool has its own folder and `index.html`:

```text
index.html                  → https://oliveres.github.io/3D/
din-rail/index.html         → https://oliveres.github.io/3D/din-rail/
mega-fuse/index.html        → https://oliveres.github.io/3D/mega-fuse/
universal-din/index.html    → https://oliveres.github.io/3D/universal-din/
smartshunt/index.html → https://oliveres.github.io/3D/smartshunt/
lilygo-tpoe-holder/index.html → https://oliveres.github.io/3D/lilygo-tpoe-holder/
lilygo-tpoe-enclosure/index.html → https://oliveres.github.io/3D/lilygo-tpoe-enclosure/
rebar-cap/index.html        → https://oliveres.github.io/3D/rebar-cap/
riser-splitter/index.html   → https://oliveres.github.io/3D/riser-splitter/
loxone-stand/index.html     → https://oliveres.github.io/3D/loxone-stand/
```

To add another tool:

1. Create a folder such as `your-next-tool/` with an `index.html` and any required assets.
2. Use relative links for local assets and downloads, so the tool works under `/3D/`.
3. Add a link or card to the root `index.html` and a row to the project table above.
4. Commit and push to `main`. GitHub Pages publishes the updated site automatically.

The new folder URL works once deployment finishes; the card on the home page is added manually. Files with other names also work at their full path, such as `your-next-tool/configurator.html`.

See [GitHub's Pages publishing documentation](https://docs.github.com/en/pages/getting-started-with-github-pages/configuring-a-publishing-source-for-your-github-pages-site).

## Credits and licensing

See each project's credits and any licence supplied with it. See the [distribution stud credits](din-rail/CREDITS.md) and [MEGA fuse holder credits](mega-fuse/CREDITS.md). No distribution licence for the two DIN rail projects has been selected yet; credits to reference designs are included. The rebar cap derivative is distributed under [CC BY-NC 4.0](rebar-cap/LICENSE.txt), with attribution to the original model by Niklas.
