import { ISERROR, TAKE } from "./module.js";

let tested = false;
let result = "";
let expected = "";

export const zeroRows = () => {
  tested = true;
  result = String(ISERROR(TAKE([[1], [2]], 0)));
  expected = "true";
};

export const oneRow = () => {
  tested = true;
  result = String(ISERROR(TAKE([[1], [2]], 1)));
  expected = "false";
};

export const calculationErrorIsRecognized = () => !tested || result === expected;
