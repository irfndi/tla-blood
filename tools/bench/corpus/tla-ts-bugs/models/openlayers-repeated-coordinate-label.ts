import { format } from "./package/src/ol/coordinate.js";

let tested = false;
let result = "";
let expected = "";

export const verticalLine = () => {
  tested = true;
  result = format([3, 4], "({x},0) to ({x},{y})");
  expected = "(3,0) to (3,4)";
};

export const singlePoint = () => {
  tested = true;
  result = format([3, 4], "({x},{y})");
  expected = "(3,4)";
};

export const labelShowsCoordinates = () => !tested || result === expected;
