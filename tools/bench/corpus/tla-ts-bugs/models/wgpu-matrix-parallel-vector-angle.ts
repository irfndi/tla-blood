import { vec3 } from "./module.js";

let tested = false;
let result = "";
let expected = "";

export const diagonalPath = () => {
  tested = true;
  result = String(vec3.angle([1, 1, 1], [2, 2, 2]));
  expected = "0";
};

export const axisPath = () => {
  tested = true;
  result = String(vec3.angle([1, 0, 0], [2, 0, 0]));
  expected = "0";
};

export const straightPath = () => !tested || result === expected;
