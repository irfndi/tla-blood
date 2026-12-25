import { ellipse } from "./module.js";

let tested = false;
let result = "";
let expected = "";

export const computedRadius = () => {
  tested = true;
  result = String(ellipse([0,0], 0.1 + 0.2, 0.3, {steps: 64}).geometry.coordinates[0].length - 1);
  expected = "64";
};

export const literalRadius = () => {
  tested = true;
  result = String(ellipse([0,0], 0.3, 0.3, {steps: 64}).geometry.coordinates[0].length - 1);
  expected = "64";
};

export const requestedSides = () => !tested || result === expected;
