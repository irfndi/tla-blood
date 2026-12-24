import { normalizePathData } from "./module.js";

let tested = false;
let result = "";
let expected = "";

export const smoothCurve = () => {
  tested = true;
  result = normalizePathData("M 10 10 C 10 0 20 0 20 10 S 30 20 30 10");
  expected = "M 10 10 C 10 0 20 0 20 10 C 20 20 30 20 30 10";
};

export const explicitCurve = () => {
  tested = true;
  result = normalizePathData("M 10 10 C 10 0 20 0 20 10 C 20 20 30 20 30 10");
  expected = "M 10 10 C 10 0 20 0 20 10 C 20 20 30 20 30 10";
};

export const controlsMatchReflection = () => !tested || result === expected;
