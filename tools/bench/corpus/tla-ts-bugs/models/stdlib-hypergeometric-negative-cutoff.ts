import cdf from "./module.js";

let tested = false;
let result = "";
let expected = "";

export const belowZero = () => {
  tested = true;
  result = String(cdf(-0.5, 2, 1, 1));
  expected = "0";
};

export const atZero = () => {
  tested = true;
  result = String(cdf(0, 2, 1, 1));
  expected = "0.5";
};

export const probabilityMatchesDraw = () => !tested || result === expected;
