import { lineSlice } from "./module.js";

let tested = false;
let result = "";
let expected = "";

export const interiorStop = () => {
  tested = true;
  result = String(JSON.stringify(lineSlice([0, 0], [1, 0], {type: "LineString", coordinates: [[0, 0], [1, 0], [1, 1]]}).geometry.coordinates));
  expected = "[[0,0],[1,0]]";
};

export const terminalStop = () => {
  tested = true;
  result = String(JSON.stringify(lineSlice([0, 0], [1, 0], {type: "LineString", coordinates: [[0, 0], [1, 0]]}).geometry.coordinates));
  expected = "[[0,0],[1,0]]";
};

export const oneLeg = () => !tested || result === expected;
