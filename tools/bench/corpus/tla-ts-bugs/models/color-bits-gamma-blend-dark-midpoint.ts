import { blend, formatHEX, newColor } from "./module.js";

let tested = false;
let result = "";
let expected = "";

export const gammaBlend = () => {
  tested = true;
  result = formatHEX(blend(newColor(0, 0, 0, 255), newColor(255, 255, 255, 255), 0.5, 2.2));
  expected = "#bababa";
};

export const defaultBlend = () => {
  tested = true;
  result = formatHEX(blend(newColor(0, 0, 0, 255), newColor(255, 255, 255, 255), 0.5));
  expected = "#808080";
};

export const whiteOnWhite = () => {
  tested = true;
  result = formatHEX(blend(newColor(255, 255, 255, 255), newColor(255, 255, 255, 255), 0.5, 129));
  expected = "#ffffff";
};

export const midpointMatchesGamma = () => !tested || result === expected;
