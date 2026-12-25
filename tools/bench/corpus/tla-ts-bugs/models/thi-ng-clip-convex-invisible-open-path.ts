import { clipConvex, line, pathFromSvg, rect } from "./module.js";

let tested = false;
let result = "";
let expected = "";

export const outsidePath = () => {
  tested = true;
  result = String(JSON.stringify(clipConvex(pathFromSvg("M5 1H7"), rect(4))));
  expected = "undefined";
};

export const outsideLine = () => {
  tested = true;
  result = String(JSON.stringify(clipConvex(line([5, 1], [7, 1]), rect(4))));
  expected = "undefined";
};

export const noVisibleStroke = () => !tested || result === expected;
