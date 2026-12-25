import romans from "./package/romans.js";

let large = "";
let small = "";
let valid = "";
let didCheckMalformed = false;
let didCheckValid = false;

const read = (text: string) => {
  try {
    return String(romans.deromanize(text));
  } catch {
    return "throws";
  }
};

export const checkMalformed = () => {
  didCheckMalformed = true;
  large = read("MMMCMMM");
  small = read("IIV");
};

export const checkValid = () => {
  didCheckValid = true;
  valid = read("MCMXCIV");
};

export const malformedNumeralsThrow = () =>
  (!didCheckMalformed || (large === "throws" && small === "throws")) &&
  (!didCheckValid || valid === "1994");