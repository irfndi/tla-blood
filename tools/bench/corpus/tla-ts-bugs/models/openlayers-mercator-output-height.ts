import { getTransform } from "./package/src/ol/proj.js";

let tested = false;
let result = "";
let expected = "";

export const suppliedOutput = () => {
  tested = true;
  result = JSON.stringify(getTransform("EPSG:3857", "EPSG:4326")([0, 0, 7], [], 3));
  expected = "[0,0,7]";
};

export const allocatedOutput = () => {
  tested = true;
  result = JSON.stringify(getTransform("EPSG:3857", "EPSG:4326")([0, 0, 7], undefined, 3));
  expected = "[0,0,7]";
};

export const outputKeepsHeight = () => !tested || result === expected;
