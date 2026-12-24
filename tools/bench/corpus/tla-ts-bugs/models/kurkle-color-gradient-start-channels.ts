import { interpolate } from "./module.js";

let tested = false;
let result = "";
let expected = "";

export const blueStart = () => {
  tested = true;
  result = (() => { const color = interpolate({ r: 12, g: 34, b: 56, a: 255 }, { r: 255, g: 255, b: 255, a: 255 }, 0); return JSON.stringify([color.r, color.g, color.b]); })();
  expected = "[12,34,56]";
};

export const blackStart = () => {
  tested = true;
  result = (() => { const color = interpolate({ r: 0, g: 0, b: 0, a: 255 }, { r: 255, g: 255, b: 255, a: 255 }, 0); return JSON.stringify([color.r, color.g, color.b]); })();
  expected = "[0,0,0]";
};

export const firstSwatchMatches = () => !tested || result === expected;
