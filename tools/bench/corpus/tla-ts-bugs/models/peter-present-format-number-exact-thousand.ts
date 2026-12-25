import { compact } from "./module.js";

let tested = false;
let result = "";
let expected = "";

export const exactThousand = () => {
  tested = true;
  result = compact(1000, { precision: 0, rounding: "up" });
  expected = "1K";
};

export const oneOver = () => {
  tested = true;
  result = compact(1001, { precision: 0, rounding: "up" });
  expected = "2K";
};

export const ceilingMatchesCount = () => !tested || result === expected;
