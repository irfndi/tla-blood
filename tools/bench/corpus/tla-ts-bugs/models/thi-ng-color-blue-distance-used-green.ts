import { distRgbBlue } from "./module.js";

let tested = false;
let result = "";
let expected = "";

export const blueOnly = () => {
  tested = true;
  result = String(distRgbBlue([0, 0, 0, 1], [0, 0, 1, 1]));
  expected = "1";
};

export const cyan = () => {
  tested = true;
  result = String(distRgbBlue([0, 0, 0, 1], [0, 1, 1, 1]));
  expected = "1";
};

export const blueDistance = () => !tested || result === expected;
