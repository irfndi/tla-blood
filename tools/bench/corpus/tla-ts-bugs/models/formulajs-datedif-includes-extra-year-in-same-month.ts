import { DATEDIF } from "./module.js";

let tested = false;
let result = "";
let expected = "";

export const fiveDaysLater = () => {
  tested = true;
  result = String(DATEDIF(new Date(2024, 3, 10), new Date(2025, 3, 15), "YD"));
  expected = "5";
};

export const anniversary = () => {
  tested = true;
  result = String(DATEDIF(new Date(2024, 3, 10), new Date(2025, 3, 10), "YD"));
  expected = "0";
};

export const nextMonth = () => {
  tested = true;
  result = String(DATEDIF(new Date(2024, 3, 10), new Date(2025, 4, 10), "YD"));
  expected = "30";
};

export const daysIgnoreYears = () => !tested || result === expected;
