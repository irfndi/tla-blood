import locale from "./module.js";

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

export const january = () => {
  tested = true;
  result = units(locale.Calendar.month.long.January);
  expected = units("يناير");
};

export const monday = () => {
  tested = true;
  result = units(locale.DatePicker.Calendar.week.short.monday);
  expected = units("الاثنين");
};

export const saturday = () => {
  tested = true;
  result = units(locale.Calendar.week.long.saturday);
  expected = units("السبت");
};

export const calendarLabelMatchesKey = () => !tested || result === expected;
