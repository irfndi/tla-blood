import { diagonalSlopeX } from "./module.js";

let tested = false;
let result = "";
let expected = "";

export const fullRow = () => {
  tested = true;
  result = JSON.stringify([...diagonalSlopeX({ cols: 2, slope: 2 })]);
  expected = "[[1,0],[0,0],[1,1],[0,1]]";
};

export const unitStep = () => {
  tested = true;
  result = JSON.stringify([...diagonalSlopeX({ cols: 2, slope: 1 })]);
  expected = "[[0,0],[1,0],[0,1],[1,1]]";
};

export const gridOrder = () => !tested || result === expected;
