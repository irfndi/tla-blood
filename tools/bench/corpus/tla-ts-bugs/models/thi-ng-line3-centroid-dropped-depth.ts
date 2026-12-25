import { centroid, line, line3 } from "./module.js";

let tested = false;
let result = "";
let expected = "";

export const spatialLine = () => {
  tested = true;
  result = String(centroid(line3([0, 2, 4], [4, 6, 8])));
  expected = "2,4,6";
};

export const flatLine = () => {
  tested = true;
  result = String(centroid(line([0, 2], [4, 6])));
  expected = "2,4";
};

export const meanOfEndpoints = () => !tested || result === expected;
