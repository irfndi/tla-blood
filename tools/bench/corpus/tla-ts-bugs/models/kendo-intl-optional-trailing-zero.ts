import formatNumber from "./module.js";

let tested = false;
let result = "";
let expected = "";

export const roundedReading = () => {
  tested = true;
  result = formatNumber(1.20501, "0.0###");
  expected = "1.205";
};

export const exactReading = () => {
  tested = true;
  result = formatNumber(1.205, "0.0###");
  expected = "1.205";
};

export const compactFraction = () => !tested || result === expected;
