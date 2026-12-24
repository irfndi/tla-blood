import { ko } from "./module.js";

const units = (label: string) => label.split("").map(c => c.charCodeAt(0)).join(",");

let tested = false;
let result = "";
let expected = "";

export const monthlyRepeat = () => {
  tested = true;
  result = units(ko.recurrenceeditor.monthly);
  expected = units("매월");
};

export const yearlyRepeat = () => {
  tested = true;
  result = units(ko.recurrenceeditor.yearly);
  expected = units("매년");
};

export const frequencyMatches = () => !tested || result === expected;
