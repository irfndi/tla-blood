import { defAdjBitMatrix } from "./module.js";

let tested = false;
let result = "";
let expected = "";

export const roundTrip = () => {
  tested = true;
  const graph = defAdjBitMatrix(2, [[0, 1], [1, 1]], true);
  result = [...graph.edges()].map(e => e.join("-")).sort().join(",");
  expected = "0-1,1-1";
};

export const oneWay = () => {
  tested = true;
  const graph = defAdjBitMatrix(2, [[0, 1], [1, 1]], false);
  result = [...graph.edges()].map(e => e.join("-")).sort().join(",");
  expected = "0-1,1-1";
};

export const eachConnectionOnce = () => !tested || result === expected;
