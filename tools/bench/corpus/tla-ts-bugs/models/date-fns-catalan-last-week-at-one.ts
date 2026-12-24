import { ca } from "./module.js";

let tested = false;
let result = "";
let expected = "";

export const oneInMorning = () => {
  tested = true;
  result = ca.formatRelative("lastWeek", new Date(1999, 11, 27, 1), new Date(2000, 0, 1));
  expected = "'el' eeee 'passat a la' p";
};

export const twoInMorning = () => {
  tested = true;
  result = ca.formatRelative("lastWeek", new Date(1999, 11, 27, 2), new Date(2000, 0, 1));
  expected = "'el' eeee 'passat a les' p";
};

export const usesShortClock = () => !tested || result === expected;
