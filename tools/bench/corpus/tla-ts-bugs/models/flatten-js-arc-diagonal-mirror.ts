import { arc, matrix, point } from "./module.js";

let tested = false;
let result = "";
let expected = "";

export const mirrorDiagonal = () => {
  tested = true;
  result = String(arc(point(0, 0), 2, 0, Math.PI / 2, true).transform(matrix(0, 1, 1, 0, 0, 0)).counterClockwise);
  expected = "false";
};

export const mirrorVertical = () => {
  tested = true;
  result = String(arc(point(0, 0), 2, 0, Math.PI / 2, true).transform(matrix(-1, 0, 0, 1, 0, 0)).counterClockwise);
  expected = "false";
};

export const mirrorReversesDirection = () => !tested || result === expected;
