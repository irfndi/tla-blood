import { time } from "./module.js";

let tested = false;
let result = 0;
let expected = 0;

export const twelveMonths = () => {
  tested = true;
  result = time(12, "month").to("s");
  expected = 31557600;
};

export const oneYear = () => {
  tested = true;
  result = time(1, "year").to("s");
  expected = 31557600;
};

export const julianYearSeconds = () => !tested || result === expected;
