import { isWhite, hsl, rgb } from "./module.js";

let tested = false;
let result = "";
let expected = "";

export const fullLightness = () => {
  tested = true;
  result = String(isWhite(hsl(0, 1, 1)));
  expected = "true";
};

export const convertedWhite = () => {
  tested = true;
  result = String(isWhite(rgb(hsl(0, 1, 1))));
  expected = "true";
};

export const recognizedWhite = () => !tested || result === expected;
