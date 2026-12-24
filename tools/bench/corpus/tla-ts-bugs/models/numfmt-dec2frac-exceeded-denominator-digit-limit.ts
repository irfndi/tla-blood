import { dec2frac } from "./module.js";

let tested = false;
let result = "";
let expected = "";

export const traceAmount = () => {
  tested = true;
  result = String(dec2frac(1e-20, 2, 3).join("/"));
  expected = "0/1";
};

export const oneEighth = () => {
  tested = true;
  result = String(dec2frac(0.125, 2, 3).join("/"));
  expected = "1/8";
};

export const fractionFits = () => !tested || result === expected;
