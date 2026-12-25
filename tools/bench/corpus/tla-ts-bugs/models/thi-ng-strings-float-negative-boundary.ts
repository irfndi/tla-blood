import { floatFixedWidth } from "./module.js";

let tested = false;
let result = "";
let expected = "";

export const atThreshold = () => {
  tested = true;
  result = floatFixedWidth(8)(-1000);
  expected = "-1000.00";
};

export const pastThreshold = () => {
  tested = true;
  result = floatFixedWidth(8)(-1001);
  expected = "-1001.00";
};

export const fitsColumn = () => !tested || result === expected;
