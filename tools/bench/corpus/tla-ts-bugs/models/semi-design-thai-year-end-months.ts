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

export const november = () => {
  tested = true;
  result = units(locale.DatePicker.months[11]);
  expected = units("พฤศจิกายน");
};

export const december = () => {
  tested = true;
  result = units(locale.DatePicker.months[12]);
  expected = units("ธันวาคม");
};

export const october = () => {
  tested = true;
  result = units(locale.DatePicker.months[10]);
  expected = units("ตุลาคม");
};

export const monthLabelMatchesNumber = () => !tested || result === expected;
