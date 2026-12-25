import { numberToText } from "./module.js";

let tested = false;
let result = "";
let expected = "";

export const largeCount = () => {
  tested = true;
  result = numberToText(123456789000);
  expected = "1.23456789E+11";
};

export const smallCount = () => {
  tested = true;
  result = numberToText(123456789);
  expected = "123456789";
};

export const keepsDigits = () => !tested || result === expected;
