import { line } from "./module.js";

let tested = false;
let result = "";
let expected = "";

export const decimalEnd = () => {
  tested = true;
  result = String([...line(10, 0.01, 2)][2]);
  expected = "0.01";
};

export const quarterEnd = () => {
  tested = true;
  result = String([...line(10, 0.25, 2)][2]);
  expected = "0.25";
};

export const lastSampleMatchesEnd = () => !tested || result === expected;
