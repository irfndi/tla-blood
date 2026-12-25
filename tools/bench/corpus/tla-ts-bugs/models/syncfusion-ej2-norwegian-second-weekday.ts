import { nb } from "./module.js";

let tested = false;
let result = "";
let expected = "";

export const secondWeekday = () => {
  tested = true;
  result = nb.recurrenceeditor.second;
  expected = "Andre";
};

export const thirdWeekday = () => {
  tested = true;
  result = nb.recurrenceeditor.third;
  expected = "Tredje";
};

export const weekdayPositionMatches = () => !tested || result === expected;
