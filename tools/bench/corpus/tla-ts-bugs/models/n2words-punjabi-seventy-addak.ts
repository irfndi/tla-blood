import { toCardinal } from "./module.js";

const units = (text: string) => {
  let result = "";
  for (let i = 0; i < text.length; i++) {
    if (i) result += ",";
    result += text.charCodeAt(i);
  }
  return result;
};

let tested = false;
let result = "";
let expected = "";

export const seventy = () => {
  tested = true;
  result = units(toCardinal(70));
  expected = units("ਸੱਤਰ");
};

export const seventyTwo = () => {
  tested = true;
  result = units(toCardinal(72));
  expected = units("ਬਹੱਤਰ");
};

export const spellingMatches = () => !tested || result === expected;
