import { arEG } from "./module.js";

let tested = false;
let result = "";
let expected = "";

const units = (pattern: string) => {
  let output = "";
  for (let i = 0; i < pattern.length; i++) {
    if (i > 0) output += " ";
    output += String(pattern.charCodeAt(i));
  }
  return output;
};

export const previousMonday = () => {
  tested = true;
  result = units(arEG.formatRelative("lastWeek", new Date(1999, 11, 27, 0), new Date(2000, 0, 1)));
  expected = units("eeee 'اللي فات الساعة' p");
};

export const nextWednesday = () => {
  tested = true;
  result = units(arEG.formatRelative("nextWeek", new Date(2000, 0, 5, 0), new Date(2000, 0, 1)));
  expected = units("eeee 'الساعة' p");
};

export const usesPastDirection = () => !tested || result === expected;
