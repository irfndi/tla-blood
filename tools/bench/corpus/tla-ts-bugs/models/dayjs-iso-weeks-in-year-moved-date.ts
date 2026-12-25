import dayjs from "dayjs";
import isLeapYear from "dayjs/plugin/isLeapYear.js";
import badMutable from "dayjs/plugin/badMutable.js";
import isoWeeksInYear from "./module.js";

dayjs.extend(isLeapYear);
dayjs.extend(isoWeeksInYear);
dayjs.extend(badMutable);

const read = (weeks: boolean) => {
  const date = dayjs("2024-01-01");
  if (weeks) date.isoWeeksInYear();
  else date.isLeapYear();
  return date.format("YYYY-MM-DD");
};

let tested = false;
let result = "";
let expected = "";

export const readCount = () => {
  tested = true;
  result = String(read(true));
  expected = "2024-01-01";
};

export const readLeapYear = () => {
  tested = true;
  result = String(read(false));
  expected = "2024-01-01";
};

export const keepsStartDate = () => !tested || result === expected;
