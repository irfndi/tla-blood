import { reduce } from "./module.js";

let tested = false;
let result = "";
let expected = "";

export const twoShifts = () => {
  tested = true;
  const total = reduce((a, b) => a + b, 0);
  total([2, 3]);
  result = String(total([7]));
  expected = "7";
};

export const oneShift = () => {
  tested = true;
  result = String(reduce((a, b) => a + b, 0)([7]));
  expected = "7";
};

export const secondTotalIsSeven = () => !tested || result === expected;
