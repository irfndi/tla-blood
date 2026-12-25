import { cubicBox } from "./module.js";

let tested = false;
let result = "";
let expected = "";

export const outsideRoot = () => {
  tested = true;
  result = String(cubicBox(0, 0, 4, 1, 6, 2, 7, 3).width);
  expected = "7";
};

export const linearX = () => {
  tested = true;
  result = String(cubicBox(0, 0, 7 / 3, 1, 14 / 3, 2, 7, 3).width);
  expected = "7";
};

export const widthMatchesSpan = () => !tested || result === expected;
