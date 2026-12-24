import geoWagner from "./module.js";

let tested = false;
let result = "";
let expected = "";

export const wideParallels = () => {
  tested = true;
  const p = geoWagner().parallels(120);
  result = String(Math.round(p.invert(p([150, 20]))[0]));
  expected = "150";
};

export const defaultParallels = () => {
  tested = true;
  const p = geoWagner().parallels(60);
  result = String(Math.round(p.invert(p([150, 20]))[0]));
  expected = "150";
};

export const longitudeRecovered = () => !tested || result === expected;
