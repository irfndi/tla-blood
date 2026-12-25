import { histogram } from "./module.js";

let tested = false;
let result = false;
let expected = false;

export const hiddenCount = () => {
  tested = true;
  result = histogram([["A", 7]], { width: 12, showValues: false }).includes("7");
  expected = false;
};

export const visibleCount = () => {
  tested = true;
  result = histogram([["A", 7]], { width: 12, showValues: true }).includes("7");
  expected = true;
};

export const countMatchesOption = () => !tested || result === expected;
