import { ms } from "./module.js";

let tested = false;
let result = "";
let expected = "";

export const pivotSeconds = () => {
  tested = true;
  result = ms.pivotview.Seconds;
  expected = "Saat";
};

export const fieldListSeconds = () => {
  tested = true;
  result = ms.pivotfieldlist.Seconds;
  expected = "Saat";
};

export const pivotMinutes = () => {
  tested = true;
  result = ms.pivotview.Minutes;
  expected = "Minit";
};

export const groupingUnitMatches = () => !tested || result === expected;
