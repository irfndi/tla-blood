import { formatHex8, interpolateWithPremultipliedAlpha } from "./module.js";

let tested = false;
let result = "";
let expected = "";

export const firstStop = () => {
  tested = true;
  result = formatHex8(interpolateWithPremultipliedAlpha(["rgba(64, 0, 0, 0.5)", "white"])(0));
  expected = "#40000080";
};

export const lastStop = () => {
  tested = true;
  result = formatHex8(interpolateWithPremultipliedAlpha(["rgba(64, 0, 0, 0.5)", "white"])(1));
  expected = "#ffffffff";
};

export const fractionalStop = () => {
  tested = true;
  result = formatHex8(interpolateWithPremultipliedAlpha(["rgb(1.5 0 0 / 88%)", "white"])(0));
  expected = "#020000e0";
};

export const matchesStop = () => !tested || result === expected;
