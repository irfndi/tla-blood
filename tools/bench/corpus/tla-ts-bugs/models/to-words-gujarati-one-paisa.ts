import { toCurrency } from "./module.js";

function units(word: string): string {
  let encoded = "";
  for (let i = 0; i < word.length; i++) {
    if (i > 0) encoded += "-";
    encoded += String(word.charCodeAt(i));
  }
  return encoded;
}

let tested = false;
let result = "";
let expected = "";

export const onePaisa = () => {
  tested = true;
  result = units(toCurrency("1.01"));
  expected = units("એક રૂપિયો અને એક પૈસો");
};

export const twoPaise = () => {
  tested = true;
  result = units(toCurrency("1.02"));
  expected = units("એક રૂપિયો અને બે પૈસા");
};

export const unitMatchesCount = () => !tested || result === expected;
