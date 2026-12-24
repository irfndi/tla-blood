import { Matrix } from "./module.js";

let tested = false;
let result = 0;
let expected = 0;

export const flatten = () => {
  const m = new Matrix();
  m.withScale();
  tested = true;
  result = m.scaleWith(2, 0).scaleY;
  expected = 0;
};

export const doubleBoth = () => {
  const m = new Matrix();
  m.withScale();
  tested = true;
  result = m.scaleWith(2).scaleY;
  expected = 2;
};

export const verticalScaleMatches = () => !tested || result === expected;
