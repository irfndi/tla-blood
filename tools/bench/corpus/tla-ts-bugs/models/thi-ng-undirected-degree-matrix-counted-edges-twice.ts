import { defAdjMatrix } from "./module.js";

let tested = false;
let result = "";
let expected = "";

export const bothDirections = () => {
  tested = true;
  const g = defAdjMatrix(3, [[0, 1], [1, 2]], true);
  result = String(g.degreeMat("inout").at(1, 1));
  expected = "2";
};

export const defaultDegree = () => {
  tested = true;
  const g = defAdjMatrix(3, [[0, 1], [1, 2]], true);
  result = String(g.degreeMat().at(1, 1));
  expected = "2";
};

export const twoRoadsMeet = () => !tested || result === expected;
