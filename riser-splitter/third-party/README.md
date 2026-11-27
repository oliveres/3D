# OpenSCAD WebAssembly runtime

The configurator embeds unmodified `openscad.wasm` and `openscad.wasm.js` from the official [OpenSCAD WASM 2022.03.20 release](https://github.com/openscad/openscad-wasm/releases/tag/2022.03.20).

- [Runtime source, patches and build instructions at this release](https://github.com/openscad/openscad-wasm/tree/2022.03.20)
- [OpenSCAD source branch used by the release build](https://github.com/ochafik/openscad/tree/filtered-number)
- [Release build recipe and dependency source locations](https://github.com/openscad/openscad-wasm/blob/2022.03.20/Makefile)
- [GNU General Public License v2 included with the runtime](OpenSCAD-COPYING.txt)

OpenSCAD and its dependencies retain their respective copyrights and licences. This notice does not assign a licence to the enclosure design. The executable is embedded as base64 in `index.html` (`cad-wasm`); the unmodified loader is in `cad-runtime`. No fonts or MCAD assets are bundled.

Verified SHA-256 hashes of the upstream release files:

```text
2dbec831e81e963dd7011606e3ddd87e9984bc04e9a4076255641d30ebe2fbf0  openscad.wasm
1519f21f9f2806a6bd14279fa0aadfb8b45304b79d89d3d7726b133ee1f2d6f7  openscad.wasm.js
```
