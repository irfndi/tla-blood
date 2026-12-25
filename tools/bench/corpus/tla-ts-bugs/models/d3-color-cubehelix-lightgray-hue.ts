import { cubehelix } from "./module.js";

let tested = false;
let result = "";
let expected = "";

export const lightGray = () => {
  tested = true;
  result = String(cubehelix("lightgray").h);
  expected = "NaN";
};

export const mediumGray = () => {
  tested = true;
  result = String(cubehelix("gray").h);
  expected = "NaN";
};

export const neutralHasNoHue = () => !tested || result === expected;
