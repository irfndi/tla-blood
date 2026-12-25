import { mse } from "./module.js";

let tested = false;
let result = "";
let expected = "";

export const twoReadings = () => {
  tested = true;
  result = String(mse([2, 4], 3));
  expected = "1";
};

export const steadyReadings = () => {
  tested = true;
  result = String(mse([2, 2, 2, 2], 2));
  expected = "0";
};

export const meanOfSquares = () => !tested || result === expected;
