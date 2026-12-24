import locale from "./package/packages/vant/src/locale/lang/ru-RU.ts";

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

export const fiveDayLimit = () => {
  tested = true;
  result = labelCodes(locale.vanCalendar.rangePrompt(5));
  expected = labelCodes("Укажите не более 5 дней");
};

export const mayTitle = () => {
  tested = true;
  result = labelCodes(locale.vanCalendar.monthTitle(2026, 5));
  expected = labelCodes("2026/5");
};

export const calendarLabelMatchesRequest = () => !tested || result === expected;
