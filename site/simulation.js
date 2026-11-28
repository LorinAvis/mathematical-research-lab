/* The ordinary scale-invariant Poisson law in log coordinates. */
(function (root) {
  "use strict";
  function generator(seed) {
    let state = seed >>> 0;
    return function () {
      state = (1664525 * state + 1013904223) >>> 0;
      return (state + 0.5) / 4294967296;
    };
  }
  function sample(seed, intensity, depth) {
    if (!Number.isInteger(seed) || seed<0 || seed>4294967295 || !Number.isFinite(intensity) || intensity<=0 ||
        !Number.isInteger(depth) || depth<1 || depth>40) throw new RangeError("Invalid sample parameters");
    const random = generator(seed), atoms = [], end = depth * Math.LN2;
    let time = 0;
    while (true) {
      time -= Math.log(random()) / intensity;
      if (time > end) break;
      atoms.push(Math.exp(-time));
    }
    return atoms;
  }
  function subsums(atoms) {
    let values = [0];
    for (const x of atoms) {
      const added = [];
      for (const v of values) if (v+x <= 1) added.push(v+x);
      values = values.concat(added);
    }
    return values.sort((a,b)=>a-b);
  }
  function intervals(values,radius) {
    const merged=[];
    for (const v of values) {
      const l=Math.max(0,v-radius),r=Math.min(1,v+radius),last=merged[merged.length-1];
      if(!last || l>last[1]) merged.push([l,r]);
      else if(r>last[1]) last[1]=r;
    }
    return merged;
  }
  const api={sample,subsums,intervals};
  if(typeof module !== "undefined" && module.exports) module.exports=api;
  else root.SubsumExperiment=api;
})(globalThis);
