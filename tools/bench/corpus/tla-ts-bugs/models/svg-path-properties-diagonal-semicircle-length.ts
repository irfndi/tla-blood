import { svgPathProperties } from "./module.js";

let orientation = "";
let result = "";
let expected = "";

export const diagonal = () => {
  orientation = "diagonal";
  result = String(Math.round(new svgPathProperties("M0 0A13 13 0 0 1 10 24").getTotalLength()));
  expected = "41";
};

export const horizontal = () => {
  orientation = "horizontal";
  result = String(Math.round(new svgPathProperties("M0 0A13 13 0 0 1 26 0").getTotalLength()));
  expected = "41";
};

export const sameLength = () => !orientation || result === expected;
