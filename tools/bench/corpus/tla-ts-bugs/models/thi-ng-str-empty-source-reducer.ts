import { str } from "./module.js";

let tested = false;
let result = "";
let expected = "";

export const blankText = () => {
  tested = true;
  result = String(typeof str("-", ""));
  expected = "string";
};

export const blankArray = () => {
  tested = true;
  result = String(typeof str("-", []));
  expected = "string";
};

export const joinedValueIsText = () => !tested || result === expected;
