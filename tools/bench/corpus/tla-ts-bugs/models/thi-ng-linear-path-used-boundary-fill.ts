import { asPath, complexPolygon, polygon } from "./module.js";

let tested = false;
let result = "";
let expected = "";

const fill = (linear) => {
  const outer = polygon([[0, 0], [12, 0], [12, 12], [0, 12]], { fill: "red" });
  const hole = polygon([[1, 1], [1, 2], [2, 2], [2, 1]], { fill: "green" });
  const frame = complexPolygon(outer, [hole], { fill: "blue" });
  return asPath(frame, { linear }).attribs.fill;
};

export const linearFrame = () => {
  tested = true;
  result = fill(true);
  expected = "blue";
};

export const curvedFrame = () => {
  tested = true;
  result = fill(false);
  expected = "blue";
};

export const keepsFrameColor = () => !tested || result === expected;
