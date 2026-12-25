import { stringToArray } from "./module.js";

let expected = 0;
let minutes = 0;

const countMinutes = (cron: string) => {
  try {
    return stringToArray(cron)[0].length;
  } catch {
    return -1;
  }
};

export const checkZeroStep = () => {
  expected = -1;
  minutes = countMinutes("*/0 * * * *");
};

export const checkTenStep = () => {
  expected = 6;
  minutes = countMinutes("*/10 * * * *");
};

export const zeroStepIsRejected = () => minutes === expected;
