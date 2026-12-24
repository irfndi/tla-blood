import { CalendarDate, IndianCalendar } from "./module.js";

let tested = false;
let result = "";
let expected = "";

export const leapYear = () => {
  tested = true;
  result = String(new IndianCalendar().getDaysInYear(new CalendarDate(new IndianCalendar(), 1942, 1, 1)));
  expected = "366";
};

export const ordinaryYear = () => {
  tested = true;
  result = String(new IndianCalendar().getDaysInYear(new CalendarDate(new IndianCalendar(), 1941, 1, 1)));
  expected = "365";
};

export const lengthMatchesMonths = () => !tested || result === expected;
