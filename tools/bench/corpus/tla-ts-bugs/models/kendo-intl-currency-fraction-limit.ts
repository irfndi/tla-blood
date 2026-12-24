import formatNumber from "./module.js";

let tested = false;
let result = "";
let expected = "";

export const zeroMaximum = () => {
  tested = true;
  result = formatNumber(12.75, { style: "currency", currency: "USD", maximumFractionDigits: 0 });
  expected = "$13";
};

export const currencyShorthand = () => {
  tested = true;
  result = formatNumber(12.75, "c0");
  expected = "$13";
};

export const wholeDollars = () => !tested || result === expected;
