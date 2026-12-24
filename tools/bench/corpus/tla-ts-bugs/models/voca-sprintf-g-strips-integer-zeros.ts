import voca from "./package/dist/voca.js";

let expected = "";
let text = "";

export const checkShortFloat = () => {
  expected = "100000";
  text = voca.sprintf("%g", 100000);
};

export const checkFraction = () => {
  expected = "1.5";
  text = voca.sprintf("%g", 1.5);
};

export const stripsOnlyFractionZeros = () => text === expected;
