import { svgPathProperties } from "./module.js";

let tested = false;
let result = "";
let expected = "";

export const shorthand = () => {
  tested = true;
  result = String(Math.round(new svgPathProperties("M10 10T20 10T40 10").getTotalLength()));
  expected = "30";
};

export const explicitCurves = () => {
  tested = true;
  result = String(Math.round(new svgPathProperties("M10 10Q10 10 20 10Q30 10 40 10").getTotalLength()));
  expected = "30";
};

export const straightLength = () => !tested || result === expected;
