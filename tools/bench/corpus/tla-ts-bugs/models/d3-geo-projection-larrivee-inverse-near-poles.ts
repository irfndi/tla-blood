import project from "./module.js";

let tested = false;
let result = "";
let expected = "";

export const polarObservation = () => {
  const p = project();
  tested = true;
  result = String(Math.round(p.invert(p([160, 86]))[1]));
  expected = "86";
};

export const temperateObservation = () => {
  const p = project();
  tested = true;
  result = String(Math.round(p.invert(p([30, 45]))[1]));
  expected = "45";
};

export const latitudeMatches = () => !tested || result === expected;
