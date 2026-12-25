import { precisionRound } from "./module.js";

let tested = false;
let result = "";
let expected = "";

export const oneInterval = () => {
  tested = true;
  result = String(precisionRound(5, 5));
  expected = "1";
};

export const threeIntervals = () => {
  tested = true;
  result = String(precisionRound(5, 15));
  expected = "2";
};

export const suggestsDigits = () => !tested || result === expected;
