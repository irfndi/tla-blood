import locale from "./module.js";
import format from "date-fns/format/index.js";

let tested = false;
let result = "";
let expected = "";

export const november = () => {
  tested = true;
  result = format(new Date(2025, 10, 14, 16, 47), locale.DatePicker.localeFormatToken.FORMAT_SWITCH_DATE);
  expected = "14.11.2025";
};

export const leapDay = () => {
  tested = true;
  result = format(new Date(2024, 1, 29, 12, 2), locale.DatePicker.localeFormatToken.FORMAT_SWITCH_DATE);
  expected = "29.02.2024";
};

export const switchShowsCalendarDate = () => !tested || result === expected;
