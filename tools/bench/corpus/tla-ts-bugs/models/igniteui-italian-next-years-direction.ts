import { CalendarResourceStringsIT } from "./module.js";

let tested = false;
let result = "";
let expected = "";

export const nextYears = () => {
  tested = true;
  result = CalendarResourceStringsIT.calendar_next_years;
  expected = "Successivi {0} anni";
};

export const previousYears = () => {
  tested = true;
  result = CalendarResourceStringsIT.calendar_previous_years;
  expected = "Precedenti {0} anni";
};

export const yearGroupMatchesDirection = () => !tested || result === expected;
