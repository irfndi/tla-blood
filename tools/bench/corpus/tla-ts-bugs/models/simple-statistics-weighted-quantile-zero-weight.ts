import weightedQuantile from "./package/src/weighted_quantile.js";

let tested = false;
let result = "";
let expected = "";

export const unsortedSpeeds = () => {
  tested = true;
  result = String(weightedQuantile([3, 2, 1, 100], [0.1, 0.2, 0.3, 0], 1));
  expected = "3";
};

export const sortedSpeeds = () => {
  tested = true;
  result = String(weightedQuantile([1, 2, 3, 100], [0.3, 0.2, 0.1, 0], 1));
  expected = "3";
};

export const largestIncludedSpeed = () => !tested || result === expected;
