import project from "./module.js";

let tested = false;
let result = "";
let expected = "";

export const arcticMarker = () => {
  const p = project();
  tested = true;
  result = String(Math.round(p.invert(p([170, 80]))[1]));
  expected = "80";
};

export const centralMarker = () => {
  const p = project();
  tested = true;
  result = String(Math.round(p.invert(p([30, 25]))[1]));
  expected = "25";
};

export const latitudeMatches = () => !tested || result === expected;
