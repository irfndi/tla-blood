import { DAY } from "./module.js";

let tested = false;
let result = "";
let expected = "";

export const lastFebruaryDay = () => {
  tested = true;
  result = String(DAY(59));
  expected = "28";
};

export const precedingDay = () => {
  tested = true;
  result = String(DAY(58));
  expected = "27";
};

export const februaryDays = () => !tested || result === expected;
