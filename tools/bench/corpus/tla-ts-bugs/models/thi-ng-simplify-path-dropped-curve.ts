import { line, path, quadratic, simplify } from "./module.js";

let tested = false;
let result = "";
let expected = "";

const endpoint = (withLine) => {
  const curve = { type: "q", geo: quadratic([1, 0], [3, 2], [5, 2]) };
  const stroke = withLine
    ? path([{ type: "m", point: [0, 0] }, { type: "l", geo: line([0, 0], [1, 0]) }, curve])
    : path([{ type: "m", point: [1, 0] }, curve]);
  const segments = simplify(stroke).segments;
  const points = segments[segments.length - 1].geo.points;
  return points[points.length - 1].join(",");
};

export const afterLine = () => {
  tested = true;
  result = endpoint(true);
  expected = "5,2";
};

export const curveOnly = () => {
  tested = true;
  result = endpoint(false);
  expected = "5,2";
};

export const keepsEnd = () => !tested || result === expected;
