import { flip, polygon3, polygon } from "./module.js";

let tested = false;
let result = "";
let expected = "";

export const face = () => {
  tested = true;
  result = flip(polygon3([[1,2,3],[4,5,6],[1,4,2]])).points.map(p => p.slice(0, 2).join(",")).join("|");
  expected = "1,4|4,5|1,2";
};

export const outline = () => {
  tested = true;
  result = flip(polygon([[1,2],[4,5],[1,4]])).points.map(p => p.join(",")).join("|");
  expected = "1,4|4,5|1,2";
};

export const orderReversed = () => !tested || result === expected;
