import { PROB } from "./module.js";

let tested = false;
let result = "";
let expected = "";

export const unsortedRows = () => {
  tested = true;
  result = String(PROB([3, 1, 2], [0.5, 0.125, 0.375], 1, 2));
  expected = "0.5";
};

export const sortedRows = () => {
  tested = true;
  result = String(PROB([1, 2, 3], [0.125, 0.375, 0.5], 1, 2));
  expected = "0.5";
};

export const probabilityMatchesRows = () => !tested || result === expected;
