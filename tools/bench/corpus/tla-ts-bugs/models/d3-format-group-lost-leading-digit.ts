import { format } from "./module.js";

let tested = false;
let result = "";
let expected = "";

export const nineColumns = () => {
  tested = true;
  result = format("09,d")(24680135);
  expected = "24,680,135";
};

export const eightColumns = () => {
  tested = true;
  result = format("08,d")(24680135);
  expected = "24,680,135";
};

export const keepsAllDigits = () => !tested || result === expected;
