import { formatWithMask } from "./module.js";

let tested = false;
let result = "";
let expected = "";

export const weight = () => {
  tested = true;
  result = formatWithMask(12, '0" kg"');
  expected = "12 kg";
};

export const label = () => {
  tested = true;
  result = formatWithMask(12, '"kg "0');
  expected = "kg 12";
};

export const keepsUnit = () => !tested || result === expected;
