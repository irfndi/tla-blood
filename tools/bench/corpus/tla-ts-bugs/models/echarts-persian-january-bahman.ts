import fa from "./package/src/i18n/langFA.ts";

const codes = (label: string) => {
  let text = "";
  for (let i = 0; i < label.length; i++) {
    if (i > 0) text += " ";
    text += String(label.charCodeAt(i));
  }
  return text;
};

let tested = false;
let result = "";
let expected = "";

export const january = () => {
  tested = true;
  result = codes(fa.time.month[0]);
  expected = codes("ژانویه");
};

export const januaryShort = () => {
  tested = true;
  result = codes(fa.time.monthAbbr[0]);
  expected = codes("ژانویه");
};

export const sunday = () => {
  tested = true;
  result = codes(fa.time.dayOfWeek[0]);
  expected = codes("یکشنبه");
};

export const namesMatchDate = () => !tested || result === expected;
