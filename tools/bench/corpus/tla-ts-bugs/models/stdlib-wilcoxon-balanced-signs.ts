import wilcoxon from "./module.js";

let tested = false;
let result = "";
let expected = "";

export const balancedRanks = () => {
  tested = true;
  result = String(wilcoxon([-1, 2, 3, -4]).pValue);
  expected = "1";
};

export const unequalRanks = () => {
  tested = true;
  result = String(wilcoxon([1, -2, 3, -4]).pValue);
  expected = "0.875";
};

export const exactProbability = () => !tested || result === expected;
