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

export const fiftyOne = () => {
  tested = true;
  result = units(toCardinal(51));
  expected = units("एक्कावन्न");
};

export const fiftyFive = () => {
  tested = true;
  result = units(toCardinal(55));
  expected = units("पंचावन्न");
};

export const fiftyTwo = () => {
  tested = true;
  result = units(toCardinal(52));
  expected = units("बावन्न");
};

export const spellingMatches = () => !tested || result === expected;
