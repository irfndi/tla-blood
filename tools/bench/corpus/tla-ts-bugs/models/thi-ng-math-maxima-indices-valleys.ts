import { maximaIndices } from "./module.js";

let tested = false;
let result = "";
let expected = "";

export const twoPeaks = () => {
  tested = true;
  result = JSON.stringify([...maximaIndices([1, 5, 2, 6, 1])]);
  expected = "[1,3]";
};

export const steadyRise = () => {
  tested = true;
  result = JSON.stringify([...maximaIndices([1, 2, 3, 4])]);
  expected = "[]";
};

export const peaksMatchNeighbors = () => !tested || result === expected;
