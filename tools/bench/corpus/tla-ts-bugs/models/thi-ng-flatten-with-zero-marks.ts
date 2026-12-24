import { flattenWith } from "./module.js";

let tested = false;
let result = "";
let expected = "";

export const withZero = () => {
  tested = true;
  const stars = x => typeof x === "number" ? "*".repeat(x) : null;
  result = [...flattenWith(stars, [1, 0, 2])].join("");
  expected = "***";
};

export const withoutZero = () => {
  tested = true;
  const stars = x => typeof x === "number" ? "*".repeat(x) : null;
  result = [...flattenWith(stars, [1, 2])].join("");
  expected = "***";
};

export const starsMatchTotal = () => !tested || result === expected;
