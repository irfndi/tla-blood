import { formatDistance } from "./module.js";

let tested = false;
let result = "";
let expected = "";

export const overTwoYears = () => {
  tested = true;
  result = formatDistance("overXYears", 2);
  expected = "mear as 2 jier";
};

export const overOneYear = () => {
  tested = true;
  result = formatDistance("overXYears", 1);
  expected = "mear as 1 jier";
};

export const yearCountIsPlain = () => !tested || result === expected;
