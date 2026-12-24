import geoInterruptedMollweideHemispheres from "./module.js";

let tested = false;
let result = "";
let expected = "";

export const edgeMarker = () => {
  tested = true;
  const p = geoInterruptedMollweideHemispheres();
  const point = p.invert(p([-20, 10]));
  result = String(point && Math.round(point[1]));
  expected = "10";
};

export const nearbyMarker = () => {
  tested = true;
  const p = geoInterruptedMollweideHemispheres();
  const point = p.invert(p([-21, 10]));
  result = String(point && Math.round(point[1]));
  expected = "10";
};

export const latitudeAvailable = () => !tested || result === expected;
