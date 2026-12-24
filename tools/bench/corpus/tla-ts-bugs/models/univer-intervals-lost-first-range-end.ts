import { generateIntervalsByPoints } from "./module.js";

let tested = false;
let result = "";
let expected = "";

export const rowRange = () => {
  tested = true;
  result = String(generateIntervalsByPoints([[4, 6]])[0][1]);
  expected = "6";
};

export const individualRows = () => {
  tested = true;
  result = String(generateIntervalsByPoints([4, 5, 6])[0][1]);
  expected = "6";
};

export const sameRows = () => !tested || result === expected;
