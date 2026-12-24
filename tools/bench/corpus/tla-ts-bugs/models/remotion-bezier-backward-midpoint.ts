import { Easing } from "./module.js";

let tested = false;
let result = "";
let expected = "";

export const beforeMidpoint = () => {
  tested = true;
  result = String(Math.round(1000 * Easing.bezier(1, 0, 0, 1)(0.4995)));
  expected = "425";
};

export const midpoint = () => {
  tested = true;
  result = String(Math.round(1000 * Easing.bezier(1, 0, 0, 1)(0.5)));
  expected = "500";
};

export const pixelMatchesCubic = () => !tested || result === expected;
