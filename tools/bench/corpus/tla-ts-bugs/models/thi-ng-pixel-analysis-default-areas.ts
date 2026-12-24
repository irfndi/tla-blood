import { deriveColorResults } from "./module.js";

let tested = false;
let result = "";
let expected = "";

export const defaultAreas = () => {
  tested = true;
  result = deriveColorResults([[1, 0, 0], [0, 1, 0]]).areas.join(",");
  expected = "0.5,0.5";
};

export const explicitAreas = () => {
  tested = true;
  result = deriveColorResults([[1, 0, 0], [0, 1, 0]], [0.25, 0.75]).areas.join(",");
  expected = "0.25,0.75";
};

export const paletteShares = () => !tested || result === expected;
