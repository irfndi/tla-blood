import { palette } from "./module.js";

let tested = false;
let result = "";
let expected = "";

export const grayBase = () => {
  tested = true;
  result = palette('#808080', { saturation: 100, lightness: 50, size: 2 }).join(',');
  expected = "#ff0000,#00ffff";
};

export const redBase = () => {
  tested = true;
  result = palette('#ff0000', { saturation: 100, lightness: 50, size: 2 }).join(',');
  expected = "#ff0000,#00ffff";
};

export const redThenCyan = () => !tested || result === expected;
