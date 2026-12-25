import { levenshtein } from "./module.js";

let tested = false;
let result = "";
let expected = "";

export const oneEdit = () => {
  tested = true;
  result = String(levenshtein([1, 2, 3], [1, 7, 8], 1));
  expected = "Infinity";
};

export const twoEdits = () => {
  tested = true;
  result = String(levenshtein([1, 2, 3], [1, 7, 8], 2));
  expected = "2";
};

export const distanceRespectsLimit = () => !tested || result === expected;
