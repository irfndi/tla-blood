import locale from "./module.js";

let tested = false;
let result = "";
let expected = "";

export const switchPattern = () => {
  tested = true;
  result = locale.DatePicker.localeFormatToken.FORMAT_SWITCH_DATE;
  expected = "dd/MM/yyyy";
};

export const yearLabel = () => {
  tested = true;
  result = locale.DatePicker.year;
  expected = "ano";
};

export const matchesDateField = () => !tested || result === expected;
