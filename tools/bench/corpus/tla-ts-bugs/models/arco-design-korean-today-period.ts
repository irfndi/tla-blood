import locale from "./module.js";

let tested = false;
let result = "";
let expected = "";

export const currentDay = () => {
  tested = true;
  const label = locale.Calendar.today;
  result = String(label.charCodeAt(0)) + "," + String(label.charCodeAt(1)) + "," + String(label.length);
  expected = "50724,45720,2";
};

export const pickerDay = () => {
  tested = true;
  const label = locale.DatePicker.today;
  result = String(label.charCodeAt(0)) + "," + String(label.charCodeAt(1)) + "," + String(label.length);
  expected = "50724,45720,2";
};

export const currentMoment = () => {
  tested = true;
  const label = locale.DatePicker.now;
  result = String(label.charCodeAt(0)) + "," + String(label.charCodeAt(1)) + "," + String(label.length);
  expected = "51648,44552,2";
};

export const matchesTimeSpan = () => !tested || result === expected;
