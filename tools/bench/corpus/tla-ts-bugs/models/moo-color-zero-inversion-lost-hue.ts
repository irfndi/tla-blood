import { MooColor } from "./module.js";

let tested = false;
let result = "";
let expected = "";

export const zeroInversion = () => {
  tested = true;
  result = new MooColor({ model: 'hsl', values: [240, 0, 40], alpha: 1 }).invert(0).saturate(100).toHex();
  expected = "#0000cc";
};

export const directSaturation = () => {
  tested = true;
  result = new MooColor({ model: 'hsl', values: [240, 0, 40], alpha: 1 }).saturate(100).toHex();
  expected = "#0000cc";
};

export const preservesBlueHue = () => !tested || result === expected;
