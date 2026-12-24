import incrmean from "./module.js";

let tested = false;
let result = "";
let expected = "";

export const largePair = () => {
  tested = true;
  const acc = incrmean();
  acc(1e308);
  result = String(acc(-1e308));
  expected = "0";
};

export const unitPair = () => {
  tested = true;
  const acc = incrmean();
  acc(1);
  result = String(acc(-1));
  expected = "0";
};

export const zeroMean = () => !tested || result === expected;
