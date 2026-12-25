import { pathFromSvg } from "./module.js";

let tested = false;
let result = "";
let expected = "";

export const compact = () => {
  tested = true;
  result = pathFromSvg("M0 0 4 0 4 3").segments.map(s => s.type).join("");
  expected = "mll";
};

export const explicit = () => {
  tested = true;
  result = pathFromSvg("M0 0L4 0 4 3").segments.map(s => s.type).join("");
  expected = "mll";
};

export const strokeSegments = () => !tested || result === expected;
