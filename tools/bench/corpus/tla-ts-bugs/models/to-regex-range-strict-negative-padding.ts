import toRegexRange from "./package/index.js";

let tested = false;
let source = "";
let expectedSource = "";
let matchesMin = false;
let matchesMax = false;
let matchesWider = false;

export const checkPaddedNegatives = () => {
  tested = true;
  expectedSource = "(?:-0[1-9]|-10)";
  source = toRegexRange("-10", "-01", { relaxZeros: false });
  const regex = new RegExp("^" + source + "$");
  matchesMin = regex.test("-10");
  matchesMax = regex.test("-01");
  matchesWider = regex.test("-010");
};

export const checkPaddedPositives = () => {
  tested = true;
  expectedSource = "(?:0[1-9]|10)";
  source = toRegexRange("01", "10", { relaxZeros: false });
  const regex = new RegExp("^" + source + "$");
  matchesMin = regex.test("01");
  matchesMax = regex.test("10");
  matchesWider = regex.test("010");
};

export const strictPatternMatchesBounds = () => !tested || (
  source === expectedSource && matchesMin && matchesMax && !matchesWider
);
