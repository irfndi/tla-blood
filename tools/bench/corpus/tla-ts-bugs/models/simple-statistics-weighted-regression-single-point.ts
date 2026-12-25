import weightedLinearRegression from "./package/src/weighted_linear_regression.js";

let tested = false;
let result = "";
let expected = "";

export const excludedReading = () => {
  tested = true;
  const line = weightedLinearRegression([[1, 4], [5, 7]], [0, 3]);
  result = String(line.m) + "," + String(line.b);
  expected = "0,7";
};

export const onlyReading = () => {
  tested = true;
  const line = weightedLinearRegression([[5, 7]], [3]);
  result = String(line.m) + "," + String(line.b);
  expected = "0,7";
};

export const horizontalFit = () => !tested || result === expected;
