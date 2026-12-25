import lastIndexOfSameValue from "./module.js";

let tested = false;
let result = "";
let expected = "";

export const startAtLength = () => {
  tested = true;
  result = JSON.stringify(lastIndexOfSameValue([10, undefined, 20], undefined, 3));
  expected = "1";
};

export const startBeyondLength = () => {
  tested = true;
  result = JSON.stringify(lastIndexOfSameValue([10, undefined, 20], undefined, 4));
  expected = "1";
};

export const foundLastMissingReading = () => !tested || result === expected;
