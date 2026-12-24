import { approximateNumber } from "./package/lib/approximate-number.js";

let tested = false;
let result = "";
let expected = "";

export const billions = () => {
  tested = true;
  result = approximateNumber(1500000000, { decimal: "," });
  expected = "1,5b";
};

export const millions = () => {
  tested = true;
  result = approximateNumber(1500000, { decimal: "," });
  expected = "1,5m";
};

export const commaKeepsDigits = () => !tested || result === expected;
