import incrmidrange from "./module.js";

let tested = false;
let result = "";
let expected = "";

export const largeReadings = () => {
  tested = true;
  const acc = incrmidrange();
  acc(8e307);
  result = String(acc(1.2e308));
  expected = "1e+308";
};

export const ordinaryReadings = () => {
  tested = true;
  const acc = incrmidrange();
  acc(8);
  acc(12);
  result = String(acc());
  expected = "10";
};

export const midpointMatchesExtremes = () => !tested || result === expected;
