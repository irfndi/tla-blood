import locale from "./module.js";

let tested = false;
let result = "";
let expected = "";

export const mayTitle = () => {
  tested = true;
  result = locale.Calendar.month.long.May;
  expected = "Mei";
};

export const mayPanel = () => {
  tested = true;
  result = locale.DatePicker.Calendar.month.short.May;
  expected = "Mei";
};

export const aprilTitle = () => {
  tested = true;
  result = locale.Calendar.month.long.April;
  expected = "April";
};

export const calendarLabelMatchesKey = () => !tested || result === expected;
