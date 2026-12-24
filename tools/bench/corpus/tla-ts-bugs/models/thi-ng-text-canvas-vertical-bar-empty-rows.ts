import { barVertical } from "./module.js";

let tested = false;
let result = "";
let expected = "";

export const halfBar = () => {
  tested = true;
  result = String(barVertical(4, 0.5, 0, 1, "|").split("|").length - 1);
  expected = "4";
};

export const fullBar = () => {
  tested = true;
  result = String(barVertical(4, 1, 0, 1, "|").split("|").length - 1);
  expected = "4";
};

export const oneSeparatorPerRow = () => !tested || result === expected;
