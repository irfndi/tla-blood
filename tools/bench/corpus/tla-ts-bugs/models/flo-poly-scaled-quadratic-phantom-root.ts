import { quadraticRoots } from "./module.js";

let tested = false;
let result = "";
let expected = "";

export const scaledCurve = () => {
  tested = true;
  result = String(quadraticRoots([1e-180, 0, 1e-180]).length);
  expected = "0";
};

export const unitCurve = () => {
  tested = true;
  result = String(quadraticRoots([1, 0, 1]).length);
  expected = "0";
};

export const noRealRoots = () => !tested || result === expected;
