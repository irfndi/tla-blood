import { rgbHsi, hsiRgb } from "./module.js";

let tested = false;
let result = "";
let expected = "";

export const orangeSwatch = () => {
  tested = true;
  const hsi = rgbHsi([], [1, 0.2, 0, 1]);
  result = String(Math.round(255 * hsiRgb([], hsi)[1]));
  expected = "51";
};

export const greenSwatch = () => {
  tested = true;
  const hsi = rgbHsi([], [0, 0.2, 0, 1]);
  result = String(Math.round(255 * hsiRgb([], hsi)[1]));
  expected = "51";
};

export const greenSurvives = () => !tested || result === expected;
