import num2words from "./module.js";

let tested = false;
let result = "";
let expected = "";

export const belowZero = () => {
  tested = true;
  result = num2words(-0.53);
  expected = "minus zero point five three";
};

export const aboveZero = () => {
  tested = true;
  result = num2words(0.53);
  expected = "zero point five three";
};

export const readingMatchesSign = () => !tested || result === expected;
