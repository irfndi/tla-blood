import CalendarChinese from "./module.js";

let tested = false;
let result = "";
let expected = "";

export const newYearsDay = () => {
  tested = true;
  const d = new CalendarChinese().fromGregorian(1929, 1, 1).toGregorian();
  result = [d.year, d.month, d.day].join("-");
  expected = "1929-1-1";
};

export const newYearsEve = () => {
  tested = true;
  const d = new CalendarChinese().fromGregorian(1928, 12, 31).toGregorian();
  result = [d.year, d.month, d.day].join("-");
  expected = "1928-12-31";
};

export const sameCivilDate = () => !tested || result === expected;
