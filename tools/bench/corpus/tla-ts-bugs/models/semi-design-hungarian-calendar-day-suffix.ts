import locale from "./module.js";

let tested = false;
let result = "";
let expected = "";

function codes(text: string) {
  let out = "";
  for (let i = 0; i < text.length; i++) {
    out += (i === 0 ? "" : ",") + String(text.charCodeAt(i));
  }
  return out;
}

export const firstDaySuffix = () => {
  tested = true;
  result = codes(locale.Calendar.datestring);
  expected = "46";
};

export const dayUnit = () => {
  tested = true;
  result = codes(locale.DatePicker.day);
  expected = "110,97,112";
};

export const matchesDayLabel = () => !tested || result === expected;
