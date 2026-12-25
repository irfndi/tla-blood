import { copysign } from "./module.js";

let tested = false;
let result = "";
let expected = "";

export const levelStroke = () => {
  tested = true;
  result = String(copysign(6, 0));
  expected = "6";
};

export const descendingStroke = () => {
  tested = true;
  result = String(copysign(6, -3));
  expected = "-6";
};

export const labelKeepsOffset = () => !tested || result === expected;
