import { findSegment } from "./module.js";

let tested = false;
let result = "";
let expected = "";

export const lastEdge = () => {
  tested = true;
  result = JSON.stringify(findSegment({ type: "MultiPolygon", coordinates: [[[[0, 0], [2, 0], [0, 2], [0, 0]]]] }, { segmentIndex: -1 }).geometry.coordinates);
  expected = "[[0,2],[0,0]]";
};

export const thirdEdge = () => {
  tested = true;
  result = JSON.stringify(findSegment({ type: "MultiPolygon", coordinates: [[[[0, 0], [2, 0], [0, 2], [0, 0]]]] }, { segmentIndex: 2 }).geometry.coordinates);
  expected = "[[0,2],[0,0]]";
};

export const closingEdgeMatches = () => !tested || result === expected;
