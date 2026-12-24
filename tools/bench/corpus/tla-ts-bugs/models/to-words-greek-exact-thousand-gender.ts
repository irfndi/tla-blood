import { toWords } from "./module.js";

function units(word: string): string {
  let result = "";
  for (let i = 0; i < word.length; i++) {
    if (i > 0) result += "-";
    result += String(word.charCodeAt(i));
  }
  return result;
}

let tested = false;
let result = "";
let expected = "";

export const countFemalePupils = () => {
  tested = true;
  result = units(toWords(1000, { gender: "feminine" }));
  expected = units("Χίλιες");
};

export const countChildren = () => {
  tested = true;
  result = units(toWords(1000));
  expected = units("Χίλια");
};

export const thousandAgrees = () => !tested || result === expected;
