import { HijriMonth } from "./module.js";

let tested = false;
let result = "";
let expected = "";

export const advanceMonth = () => {
  tested = true;
  result = String(HijriMonth.fromYm(-538, 11).next(1).getYear());
  expected = "-538";
};

export const openMonth = () => {
  tested = true;
  result = String(HijriMonth.fromYm(-538, 12).getYear());
  expected = "-538";
};

export const labelKeepsYear = () => !tested || result === expected;
