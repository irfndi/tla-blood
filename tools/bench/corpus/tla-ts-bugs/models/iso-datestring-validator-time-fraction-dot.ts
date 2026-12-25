import { isValidTime } from "./module.js";

let tested = false;
let letterValid = false;
let fractionTested = false;
let fractionValid = false;

export const checkTimes = () => {
  tested = true;
  letterValid = isValidTime("13:00:00X123");
};

export const checkFraction = () => {
  fractionTested = true;
  fractionValid = isValidTime("13:00:00.123");
};

export const rejectsBadSeconds = () => (!tested || !letterValid) && (!fractionTested || fractionValid);
