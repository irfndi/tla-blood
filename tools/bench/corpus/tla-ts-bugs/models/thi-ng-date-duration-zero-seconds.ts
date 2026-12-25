import { formatDuration, formatDurationParts } from "./module.js";

let tested = false;
let result = "";
let expected = "";

export const nearMinute = () => {
  tested = true;
  result = formatDuration(60900, "s");
  expected = "1 min, 1 s";
};

export const referenceTime = () => {
  tested = true;
  result = formatDuration(98765, "s");
  expected = "1 min, 39 s";
};

export const detailAfterSummary = () => {
  tested = true;
  const parts = [0, 0, 0, 0, 1, 0, 900];
  formatDurationParts(parts, "s");
  result = formatDurationParts(parts, "t");
  expected = "1 min, 900 ms";
};

export const roundedTime = () => !tested || result === expected;
