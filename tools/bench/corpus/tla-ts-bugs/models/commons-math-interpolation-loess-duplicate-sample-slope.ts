import { smooth } from "./module.js";

let tested = false;
let result = "";
let expected = "";

export const frameNine = () => {
  tested = true;
  result = String(smooth({xVals: [0, 0, 9, 25], yVals: [3, 3, 0, 3], weights: [1, 1, 0, 1]})[2]);
  expected = "3";
};

export const frameEight = () => {
  tested = true;
  result = String(smooth({xVals: [0, 0, 8, 25], yVals: [3, 3, 0, 3], weights: [1, 1, 0, 1]})[2]);
  expected = "3";
};

export const preservesPosition = () => !tested || result === expected;
