import { utcYear } from "./package/src/year.js";
import { timeMinute } from "./package/src/minute.js";

let tested = false;
let result = "";
let expected = "";

export const yearlyTicks = () => {
  tested = true;
  result = String(utcYear.every(1) === utcYear);
  expected = "true";
};

export const minuteTicks = () => {
  tested = true;
  result = String(timeMinute.every(1) === timeMinute);
  expected = "true";
};

export const stepOneKeepsInterval = () => !tested || result === expected;
