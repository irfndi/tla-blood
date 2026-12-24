import { convert, quantity, sub } from "./module.js";

let tested = false;
let result = "";
let expected = "";

export const scalarStart = () => {
  tested = true;
  result = String(convert(sub(quantity(10, "m"), quantity([3, 7], "m")), "m"));
  expected = "7,3";
};

export const pairedStarts = () => {
  tested = true;
  result = String(convert(sub(quantity([10, 10], "m"), quantity([3, 7], "m")), "m"));
  expected = "7,3";
};

export const remainingLengths = () => !tested || result === expected;
