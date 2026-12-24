import { equalColorObjects } from "./module.js";

let tested = false;
let result = "";
let expected = "";

export const rgbFirst = () => {
  tested = true;
  result = String(equalColorObjects({ r: 255, g: 0, b: 0 }, { r: 255, g: 0, b: 0, a: 0 }));
  expected = "false";
};

export const rgbaFirst = () => {
  tested = true;
  result = String(equalColorObjects({ r: 255, g: 0, b: 0, a: 0 }, { r: 255, g: 0, b: 0 }));
  expected = "false";
};

export const sameRgba = () => {
  tested = true;
  result = String(equalColorObjects({ r: 255, g: 0, b: 0, a: 0 }, { r: 255, g: 0, b: 0, a: 0 }));
  expected = "true";
};

export const alphaMatters = () => !tested || result === expected;
