import { xyzD50, xyzD65, xyzXyzD65_50 } from "./module.js";

let tested = false;
let result = "";
let expected = "";

export const adaptGreen = () => {
  tested = true;
  result = String(xyzD50(xyzD65(0.2, 0.7, 0.1, 1)).x);
  expected = "0.22057016";
};

export const directGreen = () => {
  tested = true;
  result = String(xyzXyzD65_50([], [0.2, 0.7, 0.1, 1])[0]);
  expected = "0.22057016";
};

export const greenKeepsAdaptedX = () => !tested || result === expected;
