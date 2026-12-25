import { getSegmentOfPoint } from "./module.js";

let tested = false;
let result = "";
let expected = "";

export const disconnected = () => {
  tested = true;
  result = String(getSegmentOfPoint("M0 0L10 0M30 0L40 0", { x: 10, y: 0 }).index);
  expected = "1";
};

export const singleStroke = () => {
  tested = true;
  result = String(getSegmentOfPoint("M0 0L10 0", { x: 10, y: 0 }).index);
  expected = "1";
};

export const containsEndpoint = () => !tested || result === expected;
