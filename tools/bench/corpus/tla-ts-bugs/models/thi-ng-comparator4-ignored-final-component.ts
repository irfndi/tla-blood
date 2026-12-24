import { comparator4 } from "./module.js";

let tested = false;
let result = "";
let expected = "";

export const differentTimes = () => {
  tested = true;
  result = String(comparator4(0, 1, 2, 3)([1, 2, 3, 4], [1, 2, 3, 5]));
  expected = "-4";
};

export const differentHeights = () => {
  tested = true;
  result = String(comparator4(0, 1, 2, 3)([1, 2, 3, 4], [1, 2, 4, 4]));
  expected = "-3";
};

export const firstDifference = () => !tested || result === expected;
