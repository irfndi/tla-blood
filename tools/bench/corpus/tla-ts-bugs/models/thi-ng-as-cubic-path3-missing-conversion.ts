import { asCubic, line3, path3 } from "./module.js";

let tested = false;
let result = "";
let expected = "";

const convert = (wrap) => {
  const segment = line3([0, 0, 3], [3, -3, 6]);
  const shape = wrap
    ? path3([{ type: "m", point: [0, 0, 3] }, { type: "l", geo: segment }])
    : segment;
  try {
    return asCubic(shape)[0].points[3].join(",");
  } catch (error) {
    return error.name;
  }
};

export const wrappedLine = () => {
  tested = true;
  result = convert(true);
  expected = "3,-3,6";
};

export const bareLine = () => {
  tested = true;
  result = convert(false);
  expected = "3,-3,6";
};

export const keepsEndpoint = () => !tested || result === expected;
