import { validateRegExpLiteral } from "./module.js";

let tested = false;
let verdict = "";

const getVerdict = (literal: string) => {
  try {
    validateRegExpLiteral(literal);
    return "valid";
  } catch (error) {
    return String(error.message).split(": ")[2];
  }
};

export const checkRangeBeforeStrings = () => {
  tested = true;
  verdict = getVerdict("/[^a-z\\q{ab}]/v");
};

export const checkStringsBeforeRange = () => {
  tested = true;
  verdict = getVerdict("/[^\\q{ab}a-z]/v");
};

export const negatedClassRejectsStrings = () =>
  !tested || verdict === "Negated character class may contain strings";
