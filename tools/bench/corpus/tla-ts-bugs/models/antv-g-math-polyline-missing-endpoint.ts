import { polylinePointAt } from "./module.js";

let tested = false;
let result = "";
let expected = "";

export const threeEdges = () => {
  tested = true;
  result = (() => { const p = polylinePointAt([[0, 0], [1, 0], [1, 4], [2, 4]], 1); return p === null ? "null" : p.x + "," + p.y; })();
  expected = "2,4";
};

export const twoEdges = () => {
  tested = true;
  result = (() => { const p = polylinePointAt([[0, 0], [2, 0], [2, 4]], 1); return p === null ? "null" : p.x + "," + p.y; })();
  expected = "2,4";
};

export const exactFractions = () => {
  tested = true;
  result = (() => { const p = polylinePointAt([[3, 1], [4, 1], [4, 3], [5, 3]], 1); return p === null ? "null" : p.x + "," + p.y; })();
  expected = "5,3";
};

export const endsAtLastVertex = () => !tested || result === expected;
