import locale from "./module.js";

function labelCodes(label: string) {
  let codes = "";
  for (let i = 0; i < label.length; i++) {
    if (i > 0) codes += ",";
    codes += String(label.charCodeAt(i));
  }
  return codes;
}

let tested = false;
let result = "";
let expected = "";

export const previousMonth = () => {
  tested = true;
  result = labelCodes(locale.Calendar.lang.previousMonth);
  expected = labelCodes("Mes anterior (RePág)");
};

export const nextMonth = () => {
  tested = true;
  result = labelCodes(locale.Calendar.lang.nextMonth);
  expected = labelCodes("Mes siguiente (AvPág)");
};

export const pickerPrevious = () => {
  tested = true;
  result = labelCodes(locale.DatePicker.lang.previousMonth);
  expected = labelCodes("Mes anterior (PageUp)");
};

export const pickerNext = () => {
  tested = true;
  result = labelCodes(locale.DatePicker.lang.nextMonth);
  expected = labelCodes("Mes siguiente (PageDown)");
};

export const monthHintsMatchKeys = () => !tested || result === expected;
