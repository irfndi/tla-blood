import logpmf from "./module.js";

let tested = false;
let result = "";
let expected = "";

export const firstSuccess = () => {
  tested = true;
  result = String(logpmf(0, 1));
  expected = "0";
};

export const oneFailure = () => {
  tested = true;
  result = String(logpmf(1, 1));
  expected = "-Infinity";
};

export const matchesCertainty = () => !tested || result === expected;
