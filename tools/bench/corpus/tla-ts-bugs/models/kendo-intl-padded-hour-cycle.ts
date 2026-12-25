import splitDateFormat from "./module.js";

let tested = false;
let result = "";
let expected = "";

export const paddedTwelve = () => {
  tested = true;
  result = String(splitDateFormat("hh:mm a")[0].hour12);
  expected = "true";
};

export const paddedTwentyFour = () => {
  tested = true;
  result = String(splitDateFormat("HH:mm")[0].hour12);
  expected = "false";
};

export const hourCycleMatchesSymbol = () => !tested || result === expected;
