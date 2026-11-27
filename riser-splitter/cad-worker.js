// A fresh OpenSCAD instance per part keeps successive renders independent.
self.onmessage = async ({data}) => {
  const log = [];
  try {
    const cad = await new Promise((resolve, reject) => {
      const instance = {
        noInitialRun: true, noExitRuntime: true,
        wasmBinary: new Uint8Array(data.wasm),
        print: message => log.push(String(message)),
        printErr: message => log.push(String(message)),
        onAbort: reason => reject(new Error(String(reason))),
        onRuntimeInitialized() { resolve(instance); }
      };
      self.OpenSCAD = instance;
      const url = URL.createObjectURL(new Blob([data.runtime], {type: 'text/javascript'}));
      try { importScripts(url); } finally { URL.revokeObjectURL(url); }
    });
    cad.FS.writeFile('/model.scad', data.source);
    const args = ['/model.scad', '-o', '/result.stl', '-D', `part=${JSON.stringify(data.part)}`];
    for (const [key, value] of Object.entries(data.params)) args.push('-D', `${key}=${JSON.stringify(value)}`);
    const result = cad.callMain(args);
    if (result !== 0) throw new Error('OpenSCAD could not build this part.');
    const bytes = cad.FS.readFile('/result.stl');
    self.postMessage({bytes: bytes.buffer}, [bytes.buffer]);
  } catch (error) {
    self.postMessage({error: error.message || String(error), log: log.slice(-12)});
  }
};
