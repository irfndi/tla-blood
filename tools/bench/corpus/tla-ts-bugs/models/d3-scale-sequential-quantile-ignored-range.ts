import sequentialQuantile from "./module.js";

let tested = false;
let result = "";
let expected = "";

export const arrayRange = () => {
  tested = true;
  result = String(sequentialQuantile([10, 20, 30], [2, 10])(20));
  expected = "6";
};

export const functionRange = () => {
  tested = true;
  result = String(sequentialQuantile([10, 20, 30], t => 2 + 8 * t)(20));
  expected = "6";
};

export const middleMarkerHasExpectedSize = () => !tested || result === expected;
