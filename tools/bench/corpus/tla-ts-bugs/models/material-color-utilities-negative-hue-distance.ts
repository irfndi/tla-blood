import { differenceDegrees } from "./module.js";

let tested = false;
let result = "";
let expected = "";

export const rotatedHue = () => {
  tested = true;
  result = String(differenceDegrees(-20, 350));
  expected = "10";
};

export const normalizedHue = () => {
  tested = true;
  result = String(differenceDegrees(340, 350));
  expected = "10";
};

export const distanceMatchesArc = () => !tested || result === expected;
