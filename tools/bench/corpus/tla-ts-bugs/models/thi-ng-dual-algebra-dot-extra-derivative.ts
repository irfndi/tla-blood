import { dot } from "./module.js";

let tested = false;
let result = "";
let expected = "";

export const oneVariable = () => {
  tested = true;
  result = String(dot([[2, 1], [3, 0]], [[3, 0], [1, 0]]));
  expected = "9,3";
};

export const twoVariables = () => {
  tested = true;
  result = String(dot([[2, 1, 0], [3, 0, 1]], [[3, 0, 0], [1, 0, 0]]));
  expected = "9,3,1";
};

export const splineMidpoint = () => {
  tested = true;
  const weights = [[0.125, -0.75], [0.375, -0.75], [0.375, 0.75], [0.125, 0.75]];
  const [x, dx] = dot([[0, 0], [150, 0], [-50, 0], [100, 0]], weights);
  const [y, dy] = dot([[10, 0], [10, 0], [100, 0], [80, 0]], weights);
  result = String([x, y, dx, dy]);
  expected = "50,52.5,-75,120";
};

export const oneSlotPerVariable = () => !tested || result === expected;
