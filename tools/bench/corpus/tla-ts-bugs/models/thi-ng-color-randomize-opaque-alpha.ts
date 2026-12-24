import { rgb } from "./module.js";
import { XsAdd } from "./node_modules/@thi.ng/random/xsadd.js";

let tested = false;
let result = "";
let expected = "";

export const translucent = () => {
  tested = true;
  result = String(rgb(0, 0, 1, 0.25).randomize(new XsAdd(123)).alpha);
  expected = "0.25";
};

export const opaque = () => {
  tested = true;
  result = String(rgb(0, 0, 1, 1).randomize(new XsAdd(123)).alpha);
  expected = "1";
};

export const alphaPreserved = () => !tested || result === expected;
