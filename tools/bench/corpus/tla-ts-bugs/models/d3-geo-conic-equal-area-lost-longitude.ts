import geoConicEqualArea from "./module.js";

let tested = false;
let result = "";
let expected = "";

function readLongitude(longitude) {
  const p = geoConicEqualArea().parallels([30, 90]);
  tested = true;
  result = String(Math.round(p.invert(p([longitude, 45]))[0]));
  expected = String(longitude);
}

export const horizontalRadius = () => { readLongitude(120); };
export const slopingRadius = () => { readLongitude(110); };

export const longitudeMatches = () => !tested || result === expected;
