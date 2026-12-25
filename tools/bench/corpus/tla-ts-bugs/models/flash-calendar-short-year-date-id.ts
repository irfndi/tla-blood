import { toDateId } from "./module.js";

let tested = false;
let result = "";
let expected = "";

export const lastDay = () => {
  tested = true;
  result = toDateId(new Date(999, 11, 31));
  expected = "0999-12-31";
};

export const nextDay = () => {
  tested = true;
  result = toDateId(new Date(1000, 0, 1));
  expected = "1000-01-01";
};

export const hasFourDigitYear = () => !tested || result === expected;
