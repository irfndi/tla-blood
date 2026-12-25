import { quadraticBounds } from "./module.js";

let tested = false;
let result = "";
let expected = "";

export const turnBack = () => {
  tested = true;
  result = String(quadraticBounds([8, 0], [8, 30], [8, 15]));
  expected = "8,0,8,20";
};

export const straightAhead = () => {
  tested = true;
  result = String(quadraticBounds([8, 0], [8, 6], [8, 15]));
  expected = "8,0,8,15";
};

export const boxMatchesCurve = () => !tested || result === expected;
