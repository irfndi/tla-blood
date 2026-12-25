import { computeCursorPos } from "./module.js";

let tested = false;
let result = "";
let expected = "";

export const pairedBreak = () => {
  tested = true;
  result = computeCursorPos("2\r\n14", 3, "\r\n").join(",");
  expected = "2,1";
};

export const singleBreak = () => {
  tested = true;
  result = computeCursorPos("2\n14", 2).join(",");
  expected = "2,1";
};

export const firstColumn = () => !tested || result === expected;
