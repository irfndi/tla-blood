import { cubicHobby2 } from "./module.js";

let tested = false;
let result = "";
let expected = "";

export const singleSpan = () => {
  tested = true;
  result = String(cubicHobby2([[0, 0], [3, 0]]).flat(2).every(Number.isFinite));
  expected = "true";
};

export const twoSpans = () => {
  tested = true;
  result = String(cubicHobby2([[0, 0], [3, 0], [3, 2]]).flat(2).every(Number.isFinite));
  expected = "true";
};

export const finiteControls = () => !tested || result === expected;
