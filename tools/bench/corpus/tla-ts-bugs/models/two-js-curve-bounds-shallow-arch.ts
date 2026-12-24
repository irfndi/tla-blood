import Two from "./module.js";

let tested = false;
let result = "";
let expected = "";

export const shallowArch = () => {
  tested = true;
  result = String(65536 * Two.Utils.getCurveBoundingBox(0, 0, 0, 1/16384, 1, 1/16384, 1, 0).max.y);
  expected = "3";
};

export const unitArch = () => {
  tested = true;
  result = String(4 * Two.Utils.getCurveBoundingBox(0, 0, 0, 1, 1, 1, 1, 0).max.y);
  expected = "3";
};

export const peakInQuarterUnits = () => !tested || result === expected;
