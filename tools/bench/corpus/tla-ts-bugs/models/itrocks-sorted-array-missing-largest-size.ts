import { SortedArrayCompareFn } from "./module.js";

let tested = false;
let result = "";
let expected = "";

export const largerSize = () => {
  tested = true;
  const sizes = new SortedArrayCompareFn((a, b) => a - b, 10, 20);
  result = String(sizes.includes(30)) + "," + String(sizes.indexOf(30));
  expected = "false,-1";
};

export const stockedSize = () => {
  tested = true;
  const sizes = new SortedArrayCompareFn((a, b) => a - b, 10, 20);
  result = String(sizes.includes(20)) + "," + String(sizes.indexOf(20));
  expected = "true,1";
};

export const sizesMatchStock = () => !tested || result === expected;
