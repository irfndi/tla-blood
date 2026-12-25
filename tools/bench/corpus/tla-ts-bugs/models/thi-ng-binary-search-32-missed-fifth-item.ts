import { binarySearch32, binarySearchNumeric } from "./module.js";

let tested = false;
let result = "";
let expected = "";

export const fixedSearch = () => {
  tested = true;
  result = String(binarySearch32([1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32], 5));
  expected = "4";
};

export const numericSearch = () => {
  tested = true;
  result = String(binarySearchNumeric([1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32], 5));
  expected = "4";
};

export const fifthItemFound = () => !tested || result === expected;
