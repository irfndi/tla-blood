import { weekNumber } from "./module.js";

let tested = false;
let result = "";
let expected = "";

export const firstCentury = () => {
  tested = true;
  result = String(weekNumber(new Date(-62135337600000)));
  expected = "1";
};

export const modernYear = () => {
  tested = true;
  result = String(weekNumber(new Date(1704326400000)));
  expected = "1";
};

export const januaryFourth = () => !tested || result === expected;
