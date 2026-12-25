import { CalendarDate, HebrewCalendar } from "./module.js";

let tested = false;
let result = 0;
let expected = 0;

export const sixthMonth = () => {
  const date = new CalendarDate(new HebrewCalendar(), 5783, 6, 14);
  result = date.add({years: 1}).month;
  expected = 7;
  tested = true;
};

export const seventhMonth = () => {
  const date = new CalendarDate(new HebrewCalendar(), 5783, 7, 14);
  result = date.add({years: 1}).month;
  expected = 8;
  tested = true;
};

export const sameHebrewMonth = () => !tested || result === expected;
