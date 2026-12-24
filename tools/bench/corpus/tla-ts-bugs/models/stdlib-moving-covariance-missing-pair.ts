import incrmcovariance from "./module.js";

let tested = false;
let result = "";
let expected = "";

export const missingPair = () => {
  tested = true;
  const acc = incrmcovariance(2, 0, 0);
  acc(NaN, 0);
  acc(1, 2);
  result = String(acc(3, 4));
  expected = "7";
};

export const completePairs = () => {
  tested = true;
  const acc = incrmcovariance(2, 0, 0);
  acc(1, 2);
  result = String(acc(3, 4));
  expected = "7";
};

export const covarianceMatchesWindow = () => !tested || result === expected;
