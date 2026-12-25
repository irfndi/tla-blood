import { sk } from "./module.js";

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

export const nextWednesday = () => {
  tested = true;
  result = units(sk.formatRelative("nextWeek", new Date(2000, 0, 5, 0), new Date(2000, 0, 1)));
  expected = units("'budúcu stredu o' p");
};

export const today = () => {
  tested = true;
  result = units(sk.formatRelative("today", new Date(2000, 0, 1, 0), new Date(2000, 0, 1)));
  expected = units("'dnes o' p");
};

export const agreesWithWeekday = () => !tested || result === expected;
