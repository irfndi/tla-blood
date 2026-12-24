import { differenceInISOWeekYears } from "./module.js";

let tested = false;
let result = "";
let expected = "";

export const morningShift = () => {
  tested = true;
  result = String(differenceInISOWeekYears(new Date(2024, 0, 2, 12), new Date(2024, 0, 2, 9)));
  expected = "0";
};

export const midnightStart = () => {
  tested = true;
  result = String(differenceInISOWeekYears(new Date(2024, 0, 2, 12), new Date(2024, 0, 2)));
  expected = "0";
};

export const noFullYears = () => !tested || result === expected;
