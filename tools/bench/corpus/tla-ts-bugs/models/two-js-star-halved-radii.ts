import Two from "./module.js";

let tested = false;
let result = "";
let expected = "";

export const firstTip = () => {
  if (tested) return;
  tested = true;
  result = String(new Two.Star(0, 0, 4, 10, 5).vertices[1].length());
  expected = "10";
};

export const declaredRadius = () => {
  if (tested) return;
  tested = true;
  result = String(new Two.Star(0, 0, 4, 10, 5).outerRadius);
  expected = "10";
};

export const starRadius = () => !tested || result === expected;
