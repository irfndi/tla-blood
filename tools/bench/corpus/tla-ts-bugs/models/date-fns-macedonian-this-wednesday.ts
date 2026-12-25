import { mk } from "./module.js";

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

export const thisWednesday = () => {
  tested = true;
  result = units(mk.formatRelative("lastWeek", new Date(1999, 11, 29), new Date(2000, 0, 1), { weekStartsOn: 1 }));
  expected = units("'оваа среда вo' p");
};

export const thisMonday = () => {
  tested = true;
  result = units(mk.formatRelative("lastWeek", new Date(1999, 11, 27), new Date(2000, 0, 1), { weekStartsOn: 1 }));
  expected = units("'овој понеделник вo' p");
};

export const matchesWeekdayGender = () => !tested || result === expected;
