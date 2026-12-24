import continuedFraction from "./module.js";

let tested = false;
let result = "";
let expected = "";

export const oneCall = () => {
  tested = true;
  result = String(continuedFraction(() => [2, 2], { keep: true, maxIter: 1 }));
  expected = "2";
};

export const earlyStop = () => {
  tested = true;
  result = String(continuedFraction(() => [0, 2], { keep: true, maxIter: 3 }));
  expected = "2";
};

export const previewMatches = () => !tested || result === expected;
