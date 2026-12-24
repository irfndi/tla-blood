import { log } from "./module.js";

let tested = false;
let result = "";
let expected = "";

export const twoVariables = () => {
  tested = true;
  result = String(log([1, 1, 0])[1]);
  expected = "1";
};

export const oneVariable = () => {
  tested = true;
  result = String(log([1, 1])[1]);
  expected = "1";
};

export const unitSlope = () => !tested || result === expected;
