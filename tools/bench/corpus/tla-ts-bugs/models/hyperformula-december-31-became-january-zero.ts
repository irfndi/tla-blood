import { DateTimeHelper } from "./module.js";

let tested = false;
let result = "";
let expected = "";

const dayOfMonth = (serial) => {
  const dates = new DateTimeHelper({
    nullDate: { year: 1899, month: 12, day: 31 },
    leapYear1900: true
  });
  return String(dates.numberToSimpleDate(serial).day);
};

export const yearEnd = () => {
  tested = true;
  result = dayOfMonth(50040);
  expected = "31";
};

export const newYear = () => {
  tested = true;
  result = dayOfMonth(50041);
  expected = "1";
};

export const dayMatchesCalendar = () => !tested || result === expected;
