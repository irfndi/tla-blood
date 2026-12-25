import { convolveClosed } from "./module.js";

let tested = false;
let result = "";
let expected = "";

export const oneWeight = () => {
  tested = true;
  try {
    result = String(convolveClosed([[0, 0], [4, 0], [0, 3]], [1]));
  } catch (error) {
    result = error.name;
  }
  expected = "0,0,4,0,0,3";
};

export const paddedWeights = () => {
  tested = true;
  result = String(convolveClosed([[0, 0], [4, 0], [0, 3]], [0, 1, 0]));
  expected = "0,0,4,0,0,3";
};

export const verticesPreserved = () => !tested || result === expected;
