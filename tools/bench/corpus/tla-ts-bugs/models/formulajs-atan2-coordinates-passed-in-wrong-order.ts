import { ATAN2 } from "./module.js";

let tested = false;
let angle = "";
let expected = "";

export const angleOfPointOneTwo = () => {
  tested = true;
  angle = ATAN2(1, 2).toFixed(4);
  expected = "1.1071";
};

export const angleOfPointOneOne = () => {
  tested = true;
  angle = ATAN2(1, 1).toFixed(4);
  expected = "0.7854";
};

export const angleMatchesPoint = () => !tested || angle === expected;
