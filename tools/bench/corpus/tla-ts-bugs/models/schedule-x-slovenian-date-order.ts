import { slSI } from "./module.js";

let tested = false;
let result = "";
let expected = "";

export const datePattern = () => {
  tested = true;
  result = slSI["MM/DD/YYYY"];
  expected = "DD.MM.YYYY";
};

export const nextMonth = () => {
  tested = true;
  result = slSI["Next month"];
  expected = "Naslednji mesec";
};

export const promptMatchesInput = () => !tested || result === expected;
