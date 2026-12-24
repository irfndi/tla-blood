import solarLunar from "./module.js";

let tested = false;
let result = "";
let expected = "";

export const leapFifth = () => {
  tested = true;
  result = String(solarLunar.leapDays(1933));
  expected = "30";
};

export const regularFifth = () => {
  tested = true;
  result = String(solarLunar.monthDays(1933, 5));
  expected = "30";
};

export const monthLengthMatchesTable = () => !tested || result === expected;
