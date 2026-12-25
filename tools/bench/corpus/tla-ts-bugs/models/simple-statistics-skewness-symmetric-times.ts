import { default as sampleSkewness } from "./module.js";

let tested = false;
let result = "";
let expected = "";

export const epochTimes = () => {
  tested = true;
  result = String(sampleSkewness([1700000000000000, 1700000000000001, 1700000000000002, 1700000000000003, 1700000000000004, 1700000000000005], true));
  expected = "0";
};

export const elapsedTimes = () => {
  tested = true;
  result = String(sampleSkewness([0, 1, 2, 3, 4, 5], true));
  expected = "0";
};

export const symmetricTimes = () => !tested || result === expected;
