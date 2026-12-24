import locale from "./module.js";
import format from "date-fns/format/index.js";

function units(text: string) {
  let encoded = "";
  for (let i = 0; i < text.length; i++) {
    if (i) encoded += " ";
    encoded += String(text.charCodeAt(i));
  }
  return encoded;
}

let tested = false;
let result = "";
let expected = "";

export const november = () => {
  tested = true;
  result = units(format(new Date(2025, 10, 14, 16, 47), locale.DatePicker.localeFormatToken.FORMAT_SWITCH_DATE));
  expected = units("14.11.2025");
};

export const leapDay = () => {
  tested = true;
  result = units(format(new Date(2024, 1, 29, 12, 2), locale.DatePicker.localeFormatToken.FORMAT_SWITCH_DATE));
  expected = units("29.02.2024");
};

export const yearBoundaryMonths = () => {
  tested = true;
  const months = locale.DatePicker.fullMonths;
  result = units(months[12] + " / " + months[1]);
  expected = units("декември / януари");
};

export const monthHeading = () => {
  tested = true;
  const date = new Date(2025, 10, 14);
  const month = locale.DatePicker.months[format(date, "L")];
  result = units(locale.DatePicker.monthText.replace("${year}", format(date, "yyyy")).replace("${month}", month));
  expected = units("ноем. 2025");
};

export const switchShowsCalendarDate = () => !tested || result === expected;
