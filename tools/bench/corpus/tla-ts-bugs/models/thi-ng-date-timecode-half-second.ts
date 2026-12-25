import { defTimecode } from "./module.js";

let tested = false;
let result = "";
let expected = "";

export const atBoundary = () => {
  tested = true;
  result = defTimecode(30)(500);
  expected = "00:00:00:15";
};

export const justAfter = () => {
  tested = true;
  result = defTimecode(30)(501);
  expected = "00:00:00:15";
};

export const sameFrame = () => !tested || result === expected;
