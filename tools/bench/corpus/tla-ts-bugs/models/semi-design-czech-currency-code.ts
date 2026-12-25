import cs_CZ from "./module.js";

function codeUnits(label: string) {
  let text = "";
  for (let i = 0; i < label.length; i++) {
    if (i) text += ",";
    text += String(label.charCodeAt(i));
  }
  return text;
}

let tested = false;
let result = "";
let expected = "";

export const koruna = () => {
  tested = true;
  result = codeUnits(cs_CZ.currency);
  expected = "67,90,75";
};

export const czechLocale = () => {
  tested = true;
  result = codeUnits(cs_CZ.code);
  expected = "99,115,45,67,90";
};

export const codesMatchCzechLocale = () => !tested || result === expected;
