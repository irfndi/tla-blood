import language from "./module.js";

let tested = false;
let result = "";
let expected = "";

export const beforeDate = () => {
  tested = true;
  result = language.searchBuilder.conditions.date.before;
  expected = "Antes";
};

export const afterDate = () => {
  tested = true;
  result = language.searchBuilder.conditions.date.after;
  expected = "Luego";
};

export const dateLabelsMatchDirection = () => !tested || result === expected;
