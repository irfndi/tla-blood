import { booleanCrosses } from "./module.js";

let tested = false;
let result = "";
let expected = "";

const markers = () => ({ type: "MultiPoint", coordinates: [[1, 2], [12, 12]] });
const line = (coordinates: number[][]) => ({ type: "LineString", coordinates });

export const twoSegments = () => {
  tested = true;
  result = String(booleanCrosses(markers(), line([[1, 1], [1, 2], [1, 4]])));
  expected = "true";
};

export const threeSegments = () => {
  tested = true;
  result = String(booleanCrosses(markers(), line([[1, 1], [1, 2], [1, 3], [1, 4]])));
  expected = "true";
};

export const markerCrossing = () => !tested || result === expected;
