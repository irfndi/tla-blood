import { readableColor } from "./module.js";

let tested = false;
let result = "";
let expected = "";

export const blueSwatch = () => {
  tested = true;
  result = readableColor("#6565e8");
  expected = "#fff";
};

export const whiteSwatch = () => {
  tested = true;
  result = readableColor("white");
  expected = "#000";
};

export const higherContrastWins = () => !tested || result === expected;
