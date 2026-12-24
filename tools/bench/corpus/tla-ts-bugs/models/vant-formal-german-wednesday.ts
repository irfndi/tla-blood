import locale from "./package/packages/vant/src/locale/lang/de-DE-formal.ts";

let tested = false;
let result = "";
let expected = "";

export const wednesday = () => {
  tested = true;
  result = locale.vanCalendar.weekdays[3];
  expected = "Mi";
};

export const monday = () => {
  tested = true;
  result = locale.vanCalendar.weekdays[1];
  expected = "Mo";
};

export const weekdayMatchesDate = () => !tested || result === expected;
