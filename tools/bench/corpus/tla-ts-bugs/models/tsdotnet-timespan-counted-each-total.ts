import { TimeSpan } from "./module.js";

let tested = false;
let result = "";
let expected = "";

export const existingSpan = () => {
  tested = true;
  result = String(TimeSpan.from(TimeSpan.fromSeconds(5)).milliseconds);
  expected = "5000";
};

export const secondsField = () => {
  tested = true;
  result = String(TimeSpan.from({ seconds: 5 }).milliseconds);
  expected = "5000";
};

export const fiveSecondDelay = () => !tested || result === expected;
