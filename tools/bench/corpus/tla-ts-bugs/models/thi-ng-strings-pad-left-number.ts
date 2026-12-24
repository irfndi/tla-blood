import { padLeft } from "./module.js";

let tested = false;
let result = "";
let expected = "";

export const pairedZeros = () => {
  tested = true;
  result = padLeft(6, "00")(12);
  expected = "000012";
};

export const singleZero = () => {
  tested = true;
  result = padLeft(6, "0")(12);
  expected = "000012";
};

export const numberFitsColumn = () => !tested || result === expected;
