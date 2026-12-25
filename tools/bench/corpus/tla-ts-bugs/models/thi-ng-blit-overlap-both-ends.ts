import { blit1d } from "./module.js";

let tested = false;
let result = "";
let expected = "";

export const bothEdges = () => {
  tested = true;
  result = JSON.stringify([...blit1d([0, 0], -1, [3, 4, 7, 8], 0)]);
  expected = "[4,7]";
};

export const leftEdge = () => {
  tested = true;
  result = JSON.stringify([...blit1d([0, 0], -1, [3, 4, 7], 0)]);
  expected = "[4,7]";
};

export const visiblePair = () => !tested || result === expected;
