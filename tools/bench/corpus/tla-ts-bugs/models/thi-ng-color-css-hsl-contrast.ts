import { contrast } from "./module.js";

let tested = false;
let result = "";
let expected = "";

export const hslGray = () => {
  tested = true;
  result = contrast("hsl(0 0% 50%)", "black").toFixed(2);
  expected = "5.28";
};

export const rgbGray = () => {
  tested = true;
  result = contrast("rgb(50% 50% 50%)", "black").toFixed(2);
  expected = "5.28";
};

export const grayContrast = () => !tested || result === expected;
