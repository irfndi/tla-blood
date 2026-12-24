import { toOrdinal } from "./module.js";

let tested = false;
let result = "";
let expected = "";

export const twoThousandth = () => {
  tested = true;
  result = toOrdinal(2000);
  expected = "Dvehiljaditi";
};

export const thousandth = () => {
  tested = true;
  result = toOrdinal(1000);
  expected = "Hiljaditi";
};

export const finishPositionMatches = () => !tested || result === expected;
