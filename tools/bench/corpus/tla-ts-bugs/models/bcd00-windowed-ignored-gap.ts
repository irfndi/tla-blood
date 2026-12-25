import { Sequence } from "./module.js";

let tested = false;
let result = "";
let expected = "";

export const spacedWindows = () => {
  tested = true;
  result = JSON.stringify(Sequence([1, 2, 3, 4, 5]).windowed(2, 3).toArray());
  expected = "[[1,2],[4,5]]";
};

export const adjacentWindows = () => {
  tested = true;
  result = JSON.stringify(Sequence([1, 2, 3, 4, 5]).windowed(2, 2).toArray());
  expected = "[[1,2],[3,4]]";
};

export const windowsMatchStep = () => !tested || result === expected;
