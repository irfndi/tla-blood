import { encodeBboxBase32 } from "./module.js";

let tested = false;
let result = "";
let expected = "";

export const smallBox = () => {
  tested = true;
  result = String(encodeBboxBase32(40, -74, 40.000002, -73.999998));
  expected = "dr57s1fbg";
};

export const largerBox = () => {
  tested = true;
  result = String(encodeBboxBase32(40, -74, 40.00004, -73.99996));
  expected = "dr57s1f";
};

export const cellMatchesBox = () => !tested || result === expected;
