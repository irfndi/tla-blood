import { differenceHueSaturation, hsl } from "./package/src/index.js";

let tested = false;
let result = "";
let expected = "";

export const redToCyan = () => {
  tested = true;
  result = String(differenceHueSaturation(hsl("red"), hsl("cyan")));
  expected = "2";
};

export const cyanToRed = () => {
  tested = true;
  result = String(differenceHueSaturation(hsl("cyan"), hsl("red")));
  expected = "2";
};

export const chordIsDiameter = () => !tested || result === expected;
