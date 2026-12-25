import { d3Ticks } from "./module.js";

let tested = false;
let result = "";
let expected = "";

export const sevenPercent = () => {
  tested = true;
  result = JSON.stringify(d3Ticks(0.07, 0.12, 5));
  expected = "[0.07,0.08,0.09,0.1,0.11,0.12]";
};

export const eightPercent = () => {
  tested = true;
  result = JSON.stringify(d3Ticks(0.08, 0.13, 5));
  expected = "[0.08,0.09,0.1,0.11,0.12,0.13]";
};

export const everyHundredth = () => !tested || result === expected;
