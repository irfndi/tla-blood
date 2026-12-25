import { window, windowBlackmanHarris } from "./module.js";

let tested = false;
let result = "";
let expected = "";

export const blockEdge = () => {
  tested = true;
  result = window(windowBlackmanHarris, 64)[0].toFixed(5);
  expected = "0.00006";
};

export const quarterPoint = () => {
  tested = true;
  result = window(windowBlackmanHarris, 65)[16].toFixed(5);
  expected = "0.21747";
};

export const correctWeight = () => !tested || result === expected;
