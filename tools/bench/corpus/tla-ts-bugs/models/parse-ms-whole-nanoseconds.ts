import parseMilliseconds from "./module.js";

let tested = false;
let result = "";
let expected = "";

export const elapsedTime = () => {
  tested = true;
  result = String(parseMilliseconds(2048.006).nanoseconds);
  expected = "0";
};

export const fractionOnly = () => {
  tested = true;
  result = String(parseMilliseconds(0.006).nanoseconds);
  expected = "0";
};

export const noNanosecondRemainder = () => !tested || result === expected;
