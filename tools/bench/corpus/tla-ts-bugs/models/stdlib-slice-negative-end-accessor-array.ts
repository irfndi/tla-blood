import slice from "./module.js";
import toAccessorArray from "./node_modules/@stdlib/array-base-to-accessor-array/lib/index.js";

let tested = false;
let result = "";
let expected = "";

export const relativeEnd = () => {
  const x = toAccessorArray([1, 2, 3, 4]);
  tested = true;
  result = JSON.stringify(slice(x, 1, -1));
  expected = "[2,3]";
};

export const absoluteEnd = () => {
  const x = toAccessorArray([1, 2, 3, 4]);
  tested = true;
  result = JSON.stringify(slice(x, 1, x.length - 1));
  expected = "[2,3]";
};

export const keepsInterior = () => !tested || result === expected;
