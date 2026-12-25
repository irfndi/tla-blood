import { preciseDivide } from "./module.js";

let tested = false;
let result = "";
let expected = "";

export const wholeUnits = () => {
  tested = true;
  result = preciseDivide("100", "4", 0);
  expected = "25";
};

export const withCents = () => {
  tested = true;
  result = preciseDivide("100", "4", 2);
  expected = "25";
};

export const shareEqualsQuarter = () => !tested || result === expected;
