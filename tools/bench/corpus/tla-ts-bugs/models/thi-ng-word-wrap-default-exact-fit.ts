import { wordWrap } from "./module.js";

let tested = false;
let result = "";
let expected = "";

export const defaultSpacing = () => {
  tested = true;
  result = String([...wordWrap(7, {}, ["red", "fox"])].length);
  expected = "1";
};

export const explicitSpacing = () => {
  tested = true;
  result = String([...wordWrap(7, { always: false }, ["red", "fox"])].length);
  expected = "1";
};

export const fitsOneLine = () => !tested || result === expected;
