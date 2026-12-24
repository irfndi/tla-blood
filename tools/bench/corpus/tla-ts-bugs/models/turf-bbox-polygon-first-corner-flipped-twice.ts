import { bboxPolygon } from "./module.js";

let tested = false;
let result = "";
let expected = "";

export const swapInPlace = () => {
  tested = true;
  result = JSON.stringify(bboxPolygon([1, 2, 3, 4]).geometry.coordinates[0].map(pair => pair.reverse()));
  expected = "[[2,1],[2,3],[4,3],[4,1],[2,1]]";
};

export const swapCopies = () => {
  tested = true;
  result = JSON.stringify(bboxPolygon([1, 2, 3, 4]).geometry.coordinates[0].map(pair => pair.slice().reverse()));
  expected = "[[2,1],[2,3],[4,3],[4,1],[2,1]]";
};

export const swappedRectangle = () => !tested || result === expected;
