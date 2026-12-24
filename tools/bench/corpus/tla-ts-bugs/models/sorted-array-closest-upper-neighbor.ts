import { sortedArray } from "./module.js";

let tested = false;
let result = "";
let expected = "";

export const nearUpper = () => {
  tested = true;
  const settings = sortedArray();
  settings.insert(10);
  settings.insert(20);
  result = String(settings.closest(18));
  expected = "20";
};

export const nearLower = () => {
  tested = true;
  const settings = sortedArray();
  settings.insert(10);
  settings.insert(20);
  result = String(settings.closest(12));
  expected = "10";
};

export const nearestSetting = () => !tested || result === expected;
