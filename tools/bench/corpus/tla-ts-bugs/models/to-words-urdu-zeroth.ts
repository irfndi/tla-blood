import { toOrdinal } from "./module.js";

const codes = (word: string) => Array.from(word, letter => letter.charCodeAt(0)).join(",");

let tested = false;
let result = "";
let expected = "";

export const zerothLaw = () => {
  tested = true;
  result = codes(toOrdinal(0));
  expected = codes("صفرواں");
};

export const firstLaw = () => {
  tested = true;
  result = codes(toOrdinal(1));
  expected = codes("پہلا");
};

export const lawHasOrdinal = () => !tested || result === expected;
