import { ca } from "./module.js";

let tested = false;
let result = "";
let expected = "";

const units = (text: string) => {
  let codes = "";
  for (let i = 0; i < text.length; i++) {
    if (i > 0) codes += " ";
    codes += String(text.charCodeAt(i));
  }
  return codes;
};

export const fortySecondDay = () => {
  tested = true;
  result = units(ca.localize.ordinalNumber(42, { unit: "dayOfYear" }));
  expected = units("42è");
};

export const secondDay = () => {
  tested = true;
  result = units(ca.localize.ordinalNumber(2, { unit: "dayOfYear" }));
  expected = units("2n");
};

export const correctOrdinal = () => !tested || result === expected;
