import { closestPrimaryHue } from "./module.js";

let tested = false;
let result = "";
let expected = "";

export const orangeSide = () => {
  tested = true;
  result = String(closestPrimaryHue(0.1));
  expected = "2";
};

export const yellow = () => {
  tested = true;
  result = String(closestPrimaryHue(1 / 6));
  expected = "2";
};

export const nearestHue = () => !tested || result === expected;
