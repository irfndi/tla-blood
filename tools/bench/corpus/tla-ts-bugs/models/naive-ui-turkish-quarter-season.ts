import trTR from "./module.js";

let tested = false;
let result = "";
let expected = "";

export const quarterPrompt = () => {
  tested = true;
  result = trTR.DatePicker.quarterPlaceholder.split("").map((letter) => letter.charCodeAt(0)).join(",");
  expected = "199,101,121,114,101,107,32,83,101,231,105,110";
};

export const monthPrompt = () => {
  tested = true;
  result = trTR.DatePicker.monthPlaceholder.split("").map((letter) => letter.charCodeAt(0)).join(",");
  expected = "65,121,32,83,101,231,105,110";
};

export const promptMatchesPeriod = () => !tested || result === expected;
