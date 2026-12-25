import uzUZ from "./module.js";

let tested = false;
let result = "";
let expected = "";

export const firstColumn = () => {
  tested = true;
  result = String(uzUZ.DatePicker.firstDayOfWeek);
  expected = "0";
};

export const dayFormat = () => {
  tested = true;
  result = uzUZ.DatePicker.dayFormat;
  expected = "eeeeee";
};

export const weekdaySettingsMatch = () => !tested || result === expected;
