import { intersectCircleCircle } from "./module.js";

let tested = false;
let result = "";
let expected = "";

export const nestedRings = () => {
  tested = true;
  result = String(intersectCircleCircle([3, 4], [3, 4], 2, 5).type);
  expected = "0";
};

export const offsetRings = () => {
  tested = true;
  result = String(intersectCircleCircle([3, 4], [4, 4], 2, 5).type);
  expected = "0";
};

export const outlinesAreSeparate = () => !tested || result === expected;
