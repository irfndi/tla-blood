import { geoHammerRetroazimuthal } from "./module.js";

let tested = false;
let result = "";
let expected = "";

export const mapCenter = () => {
  tested = true;
  const p = geoHammerRetroazimuthal();
  const point = p([0, 45]);
  const location = p.invert(point);
  result = String(Math.round(location[1]));
  expected = "45";
};

export const nearbyMarker = () => {
  tested = true;
  const p = geoHammerRetroazimuthal();
  const point = p([0, 44]);
  const location = p.invert(point);
  result = String(Math.round(location[1]));
  expected = "44";
};

export const keepsLatitude = () => !tested || result === expected;
