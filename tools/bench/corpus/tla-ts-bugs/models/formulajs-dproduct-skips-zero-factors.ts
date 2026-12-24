import { DPRODUCT } from "./module.js";

let tested = false;
let result = "";
let expected = "";

export const zeroFactor = () => {
  tested = true;
  result = String(DPRODUCT([["ID", "a", "b", "c"], ["Day", 1, 2, 3], ["Units", 2, 0, 4]], "Units", [["Day", ">0"]]));
  expected = "0";
};

export const positiveFactors = () => {
  tested = true;
  result = String(DPRODUCT([["ID", "a", "b", "c"], ["Day", 1, 2, 3], ["Units", 2, 3, 4]], "Units", [["Day", ">0"]]));
  expected = "24";
};

export const productIncludesEachMatch = () => !tested || result === expected;
