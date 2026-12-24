import { mix, oklch } from "./module.js";

let tested = false;
let result = "";
let expected = "";

export const crossZero = () => {
  tested = true;
  result = String(mix([], oklch(0.6, 0.1, 0.875), oklch(0.6, 0.1, 0.125), 0.5)[2]);
  expected = "0";
};

export const sameHue = () => {
  tested = true;
  result = String(mix([], oklch(0.5, 0.1, 0), oklch(0.7, 0.1, 0), 0.5)[2]);
  expected = "0";
};

export const midpointHue = () => !tested || result === expected;
