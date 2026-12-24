import { orthoNormal3 } from "./module.js";

let tested = false;
let result = "";
let expected = "";

export const inPlace = () => {
  tested = true;
  result = JSON.stringify(orthoNormal3(null, [0, 0, 1], [1, 0, 1], [0, 1, 1], false));
  expected = "[0,0,1]";
};

export const freshBuffer = () => {
  tested = true;
  result = JSON.stringify(orthoNormal3([], [0, 0, 1], [1, 0, 1], [0, 1, 1], false));
  expected = "[0,0,1]";
};

export const pointsUp = () => !tested || result === expected;
