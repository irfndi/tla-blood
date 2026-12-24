import { binarySearchArray } from "./module.js";

let tested = false;
let result = "";
let expected = "";

export const maximumTarget = () => {
  tested = true;
  result = String(binarySearchArray([0, 1, 2, 3, 4, 4, 4, 5, 5, 5], 5));
  expected = "9";
};

export const interiorTarget = () => {
  tested = true;
  result = String(binarySearchArray([0, 1, 2, 3, 4, 4, 4, 5, 5, 5], 1));
  expected = "2";
};

export const indexMatchesExample = () => !tested || result === expected;
