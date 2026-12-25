import fn from "./module.js";

let tested = false;
let result = "";
let expected = "";

export const twelveMonths = () => {
  tested = true;
  result = String(fn(15, 0, [3, 4], false)[2][3]);
  expected = "0";
};

export const fourQuarters = () => {
  tested = true;
  result = String(fn(15, 0, [2, 2], false)[1][1]);
  expected = "0";
};

export const endsAtZero = () => !tested || result === expected;
