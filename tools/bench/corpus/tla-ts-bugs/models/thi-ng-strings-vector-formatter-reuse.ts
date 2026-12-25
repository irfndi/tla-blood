import { vector } from "./module.js";

let tested = false;
let result = "";
let expected = "";

export const bothUnits = () => {
  tested = true;
  result = vector(2, (x) => x + "m")([1, 2]) + " / " + vector(2, (x) => x + "ft")([1, 2]);
  expected = "[1m,2m] / [1ft,2ft]";
};

export const numericPrecision = () => {
  tested = true;
  result = vector(2, 1)([1, 2]);
  expected = "[1.0,2.0]";
};

export const usesRequestedFormat = () => !tested || result === expected;
