import { bounds } from "./module.js";

let tested = false;
let result = "";
let expected = "";

export const shortSweep = () => {
  tested = true;
  result = String(bounds([0,0], [2,2], 0, 0, 2)[1][1]);
  expected = "2";
};

export const halfCircle = () => {
  tested = true;
  result = String(bounds([0,0], [2,2], 0, 0, Math.PI)[1][1]);
  expected = "2";
};

export const topIncludesPeak = () => !tested || result === expected;
