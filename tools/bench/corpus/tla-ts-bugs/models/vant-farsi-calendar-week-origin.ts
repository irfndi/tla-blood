import locale from "./package/packages/vant/src/locale/lang/fa-IR.ts";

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

export const saturdayStart = () => {
  tested = true;
  result = labelCodes(locale.vanCalendar.weekdays[6]);
  expected = labelCodes("شنبه");
};

export const julyTitle = () => {
  tested = true;
  result = labelCodes(locale.vanCalendar.monthTitle(2023, 7));
  expected = labelCodes("2023/7");
};

export const firstColumnOrTitleMatches = () => !tested || result === expected;
