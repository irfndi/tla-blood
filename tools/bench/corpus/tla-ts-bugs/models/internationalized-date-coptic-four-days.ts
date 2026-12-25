import { CalendarDate, CopticCalendar } from "./module.js";

let tested = false;
let result = "";
let expected = "";

export const beforeEra = () => {
  tested = true;
  result = String(new CopticCalendar().getDaysInMonth(new CalendarDate(new CopticCalendar(), "BCE", 2, 13, 1)));
  expected = "6";
};

export const afterEra = () => {
  tested = true;
  result = String(new CopticCalendar().getDaysInMonth(new CalendarDate(new CopticCalendar(), "CE", 3, 13, 1)));
  expected = "6";
};

export const sixDays = () => !tested || result === expected;
