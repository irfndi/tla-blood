import { toOrdinal } from "./module.js";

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

export const billionthVisit = () => {
  tested = true;
  result = units(toOrdinal(1000000000));
  expected = units("एक अर्बौं");
};

export const tenMillionthVisit = () => {
  tested = true;
  result = units(toOrdinal(10000000));
  expected = units("एक करोडौं");
};

export const rankHasEnding = () => !tested || result === expected;
