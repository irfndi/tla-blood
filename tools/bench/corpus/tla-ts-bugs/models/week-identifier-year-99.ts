import weekIdentifier from "./module.js";

let tested = false;
let result = "";
let expected = "";

export const thursday = () => {
  tested = true;
  result = String(weekIdentifier("0099-12-31T12:00:00"));
  expected = "-97572";
};

export const friday = () => {
  tested = true;
  result = String(weekIdentifier("0100-01-01T12:00:00"));
  expected = "-97572";
};

export const weekMatchesEpoch = () => !tested || result === expected;
