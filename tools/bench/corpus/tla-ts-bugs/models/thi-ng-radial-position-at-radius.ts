import { radial2 } from "./module.js";

let tested = false;
let result = "";
let expected = "";

export const boundaryVertex = () => {
  tested = true;
  result = String(radial2([0, 0], 5).includesPosition([3, 4]));
  expected = "true";
};

export const interiorVertex = () => {
  tested = true;
  result = String(radial2([0, 0], 5).includesPosition([3, 3]));
  expected = "true";
};

export const includesVertex = () => !tested || result === expected;
