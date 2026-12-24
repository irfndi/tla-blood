import mode from "./module.js";

let tested = false;
let result = "";
let expected = "";

export const fractionalShape = () => {
  tested = true;
  result = String(mode(0.5, 0.5));
  expected = "0";
};

export const unitShape = () => {
  tested = true;
  result = String(mode(1, 0.5));
  expected = "0";
};

export const mostLikelyCountIsZero = () => !tested || result === expected;
