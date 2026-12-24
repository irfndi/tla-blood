import lastCodePoint from "./module.js";

let tested = false;
let result = "";
let expected = "";

export const shortLabel = () => {
  tested = true;
  result = String(lastCodePoint("A", 1));
  expected = "A";
};

export const longLabel = () => {
  tested = true;
  result = String(lastCodePoint("Room A", 1));
  expected = "A";
};

export const lastLetterIsA = () => !tested || result === expected;
