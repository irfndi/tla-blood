import { formatDuration } from "./package/src/index.ts";

let tested = false;
let result = "";
let expected = "";

export const quarterMillisecond = () => {
  tested = true;
  result = formatDuration(0.25);
  expected = "0ms";
};

export const zeroMilliseconds = () => {
  tested = true;
  result = formatDuration(0);
  expected = "0ms";
};

export const zeroHasLabel = () => !tested || result === expected;
