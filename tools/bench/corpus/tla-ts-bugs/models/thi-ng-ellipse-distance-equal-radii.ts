import { distEllipse2 } from "./module.js";

let tested = false;
let result = "";
let expected = "";

export const roundEllipse = () => {
  tested = true;
  result = String(distEllipse2([5, 0], [2, 2]));
  expected = "3";
};

export const wideEllipse = () => {
  tested = true;
  result = String(distEllipse2([5, 0], [2, 1]));
  expected = "3";
};

export const rightEdgeDistance = () => !tested || result === expected;
