import { opacity } from "./module.js";

let tested = false;
let result = "";
let expected = "";

export const undershoot = () => {
  tested = true;
  result = String(opacity([], [0.5, 0, 0, 0.5], -0.0625)[3]);
  expected = "0";
};

export const halfStrength = () => {
  tested = true;
  result = String(opacity([], [0.5, 0, 0, 0.5], 0.5)[3]);
  expected = "0.25";
};

export const alphaMatchesFade = () => !tested || result === expected;
