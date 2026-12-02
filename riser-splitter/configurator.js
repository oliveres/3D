// Client-side CAD for GitHub Pages and downloaded offline packages.
(() => {
  const byId = id => document.getElementById(id);
  const cache = new Map();
  const keyOf = p => JSON.stringify(['riser_width','riser_height','conduit_diameter','conduit_inner_diameter','rack_side'].map(k => p[k]));
  let wasm, workerURL;
  function initialise() {
    if (wasm) return;
    const bytes = atob(byId('cad-wasm').textContent.trim());
    wasm = Uint8Array.from(bytes, ch => ch.charCodeAt(0));
    workerURL = URL.createObjectURL(new Blob([byId('cad-worker').textContent], {type:'text/javascript'}));
  }
  function meshFromSTL(buffer) {
    const view = new DataView(buffer), vertices = [], faces = [], lookup = new Map();
    function vertex(x,y,z) {
      if (![x,y,z].every(Number.isFinite)) throw new Error('Invalid CAD vertex.');
      const key = `${x},${y},${z}`;
      if (!lookup.has(key)) { lookup.set(key,vertices.length/3); vertices.push(x,y,z); }
      faces.push(lookup.get(key));
    }
    if (buffer.byteLength >= 84 && 84+50*view.getUint32(80,true) === buffer.byteLength) {
      for(let i=0;i<view.getUint32(80,true);i++) for(let j=0;j<3;j++) {
        const o=84+50*i+12+12*j;
        vertex(view.getFloat32(o,true),view.getFloat32(o+4,true),view.getFloat32(o+8,true));
      }
    } else {
      const text = new TextDecoder().decode(buffer);
      for(const m of text.matchAll(/\bvertex\s+([-+\d.eE]+)\s+([-+\d.eE]+)\s+([-+\d.eE]+)/g)) vertex(Number(m[1]),Number(m[2]),Number(m[3]));
    }
    if(faces.length < 12 || faces.length%3) throw new Error('CAD returned an incomplete mesh.');
    return {vertices,faces};
  }
  function render(part,params) {
    initialise();
    return new Promise((resolve,reject) => {
      const worker = new Worker(workerURL);
      const timer = setTimeout(() => finish(new Error('Rendering took too long. Try again on a desktop browser or use the OpenSCAD source.')),240000);
      function finish(error,mesh) { clearTimeout(timer);worker.terminate();error?reject(error):resolve(mesh); }
      worker.onerror = event => finish(new Error(event.message || 'The CAD worker could not start.'));
      worker.onmessage = ({data}) => {
        if(data.error) return finish(new Error(data.error));
        try { finish(null,meshFromSTL(data.bytes)); } catch(error) { finish(error); }
      };
      // Structured cloning preserves the master WASM bytes for the next part.
      worker.postMessage({part,params,wasm:wasm.buffer,runtime:byId('cad-runtime').textContent,source:byId('cad-source').textContent});
    });
  }
  window.buildBrowserModel = async (p,previous) => {
    if(!cache.size) for(const id of ['mesh-data','right-mesh-data']) {
      const preset=JSON.parse(byId(id).textContent);cache.set(keyOf(preset.params),preset);
    }
    const ranges={riser_width:[6,18],riser_height:[6,18],conduit_diameter:[10,16],conduit_inner_diameter:[4,14]};
    for(const [k,[low,high]] of Object.entries(ranges)) {
      if(!Number.isFinite(p[k])||p[k]<low||p[k]>high) throw new Error(`Enter ${low}–${high} mm for ${k.replaceAll('_',' ')}.`);
      p[k]=Math.round(p[k]*1000)/1000;
    }
    if(!['left','right'].includes(p.rack_side)||p.conduit_inner_diameter>p.conduit_diameter-2) throw new Error('Check the conduit diameters and rack side.');
    if(cache.has(keyOf(p))) return cache.get(keyOf(p));
    byId('buildStatus').textContent='Building base in your browser (1/2)… This can take about a minute.';
    const base=await render('base',p);
    byId('buildStatus').textContent='Building lid in your browser (2/2)…';
    const sameLid=Object.keys(ranges).every(k=>p[k]===previous.params[k]);
    const lid=sameLid?previous.parts.lid:await render('lid',p);
    const hh=Math.ceil(2*Math.max(15,Math.max(p.riser_height,p.conduit_diameter)/2+8))/2;
    const finTop=hh+p.conduit_inner_diameter/2;
    const next=JSON.parse(JSON.stringify(previous));
    next.params={...p};next.parts={base,lid};next.body=[46,previous.body[1],2*hh];next.half_height=hh;
    delete next.validation;
    Object.assign(next.divider,{height_above_floor:finTop-3,top_z:finTop,lid_gap:2*hh-3-finTop,end_top_z:hh,end_height_above_floor:hh-3});
    next.riser_stop.aperture_axes=[p.riser_width-3,p.riser_height-3].map(v=>Math.round(v*1000)/1000);
    next.conduit_rib.tip_diameter=Math.round((p.conduit_diameter-.7)*1000)/1000;
    Object.assign(next.tie_channel,{floor_below_riser:hh-p.riser_height/2-2.8,floor_below_conduit:hh-p.conduit_diameter/2-2.8});
    Object.assign(next.rack,{side:p.rack_side,layout_lid_x:p.rack_side==='right'?81:54,hole_centres:[previous.body[1]/2-44.45/2,previous.body[1]/2+44.45/2].map(y=>[p.rack_side==='right'?64:-18,y])});
    if(cache.size>=8) cache.delete(cache.keys().next().value);
    cache.set(keyOf(p),next);
    return next;
  };
})();
