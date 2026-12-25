import locale from "./module.js";

let tested = false;
let result = "";
let expected = "";

export const shortDate = () => {
  tested = true;
  result = locale.DatePicker.shortDateFormat;
  expected = "dd/MM/yyyy";
};

export const monthHeading = () => {
  tested = true;
  result = locale.Calendar.formattedMonthPattern;
  expected = "MMM, yyyy";
};

export const datePatternsMatch = () => !tested || result === expected;
