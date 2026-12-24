import formatInterpolate from "./module.js";

let tested = false;
let result = "";
let expected = "";

export const increase = () => {
  tested = true;
  result = formatInterpolate([{specifier: "i", flags: "+0", width: 4}], 9);
  expected = "+009";
};

export const decrease = () => {
  tested = true;
  result = formatInterpolate([{specifier: "i", flags: "+0", width: 4}], -9);
  expected = "-009";
};

export const signPrecedesPadding = () => !tested || result === expected;
