import { fitAllIntoBounds2, fitIntoBounds2, rect } from "./module.js";

let tested = false;
let result = "";
let expected = "";

const height = (quad) => String(quad.points[2][1] - quad.points[0][1]);

export const tilePair = () => {
  tested = true;
  result = height(fitAllIntoBounds2([rect([0, 0], [2, 2]), rect([2, 0], [2, 2])], rect([0, 0], [8, 4]))[0]);
  expected = "4";
};

export const singleTile = () => {
  tested = true;
  result = height(fitIntoBounds2(rect([0, 0], [2, 2]), rect([0, 0], [4, 4])));
  expected = "4";
};

export const keepsHeight = () => !tested || result === expected;
