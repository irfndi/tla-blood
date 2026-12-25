import { findNth } from "./module.js";

let tested = false;
let result = "";
let expected = "";

export const afterShortBatch = () => {
  tested = true;
  const second = findNth(x => x > 0, 1);
  second([3]);
  result = String(second([4, 7]));
  expected = "7";
};

export const freshSearch = () => {
  tested = true;
  result = String(findNth(x => x > 0, 1)([4, 7]));
  expected = "7";
};

export const secondReadingIsSeven = () => !tested || result === expected;
