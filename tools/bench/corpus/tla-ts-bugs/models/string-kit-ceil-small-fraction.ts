import StringNumber from "./module.js";

let tested = false;
let result = "";
let expected = "";

export const fiveHundredths = () => {
  tested = true;
  result = new StringNumber(0.05).ceil().toString();
  expected = "1";
};

export const fiveTenths = () => {
  tested = true;
  result = new StringNumber(0.5).ceil().toString();
  expected = "1";
};

export const ceilingIsOne = () => !tested || result === expected;
