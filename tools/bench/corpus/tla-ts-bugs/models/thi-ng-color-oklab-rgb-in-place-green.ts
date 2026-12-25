import { oklabRgb } from "./module.js";

let tested = false;
let result = "";
let expected = "";

export const nullOutput = () => {
  tested = true;
  const pixel = [0.5, 0, 0, 0.75];
  oklabRgb(null, pixel);
  result = String(pixel[1]);
  expected = "0.125";
};

export const explicitOutput = () => {
  tested = true;
  const pixel = [0.5, 0, 0, 0.75];
  oklabRgb(pixel, pixel);
  result = String(pixel[1]);
  expected = "0.125";
};

export const greenWritten = () => !tested || result === expected;
