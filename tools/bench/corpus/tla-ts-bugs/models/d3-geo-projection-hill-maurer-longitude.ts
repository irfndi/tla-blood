import { geoHill } from "./module.js";

let tested = false;
let result = "";
let expected = "";

export const maurer = () => {
  tested = true;
  const p = geoHill().ratio(0).scale(100);
  const point = p([150, 60]);
  const location = p.invert(point);
  result = String(Math.round(location[0] * 1000) / 1000);
  expected = "150";
};

export const defaultHill = () => {
  tested = true;
  const p = geoHill().scale(100);
  const point = p([150, 60]);
  const location = p.invert(point);
  result = String(Math.round(location[0] * 1000) / 1000);
  expected = "150";
};

export const keepsLongitude = () => !tested || result === expected;
