import { cothNumber } from "./module.js";

let tested = false;
let result = "";
let expected = "";

export const largeArgument = () => {
  tested = true;
  result = String(cothNumber(500));
  expected = "1";
};

export const smallerArgument = () => {
  tested = true;
  result = String(cothNumber(50));
  expected = "1";
};

export const roundedToOne = () => !tested || result === expected;
