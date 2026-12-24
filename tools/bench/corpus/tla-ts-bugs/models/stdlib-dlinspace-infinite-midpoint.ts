import dlinspace from "./module.js";

let tested = false;
let result = "";
let expected = "";

export const wideInterval = () => {
  tested = true;
  result = String(dlinspace(3, -1e308, 1e308, true, new Float64Array(3), 1)[1]);
  expected = "0";
};

export const unitInterval = () => {
  tested = true;
  result = String(dlinspace(3, -1, 1, true, new Float64Array(3), 1)[1]);
  expected = "0";
};

export const centerIsZero = () => !tested || result === expected;
