import { classifyCrossing } from "./module.js";

let tested = false;
let result = "";
let expected = "";

export const upperFirst = () => {
  tested = true;
  result = String(classifyCrossing(0, 0.375, -0.125, 0.25, 0.25));
  expected = "equal";
};

export const lowerFirst = () => {
  tested = true;
  result = String(classifyCrossing(-0.125, 0.25, 0, 0.375, 0.25));
  expected = "equal";
};

export const risingPairIsEqual = () => !tested || result === expected;
