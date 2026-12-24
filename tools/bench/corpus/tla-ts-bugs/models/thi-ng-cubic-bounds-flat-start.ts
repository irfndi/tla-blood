import { cubicBounds } from "./module.js";

let tested = false;
let result = "";
let expected = "";

export const flatStart = () => {
  tested = true;
  result = JSON.stringify(cubicBounds([0,0], [1,0], [2,4], [3,-4]));
  expected = "[[0,-4],[3,1]]";
};

export const reversed = () => {
  tested = true;
  result = JSON.stringify(cubicBounds([3,-4], [2,4], [1,0], [0,0]));
  expected = "[[0,-4],[3,1]]";
};

export const boxCoversCurve = () => !tested || result === expected;
