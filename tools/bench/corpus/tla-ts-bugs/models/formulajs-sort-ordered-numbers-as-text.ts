import { SORT } from "./module.js";

let tested = false;
let result = "";
let expected = "";

export const differentWidths = () => {
  tested = true;
  result = JSON.stringify(SORT([[2], [10]]));
  expected = "[[2],[10]]";
};

export const singleDigits = () => {
  tested = true;
  result = JSON.stringify(SORT([[2], [1]]));
  expected = "[[1],[2]]";
};

export const ascendingCounts = () => !tested || result === expected;
