import { cm, m } from "./module.js";

let tested = false;
let result = "";
let expected = "";

export const percentage = () => {
  tested = true;
  try {
    result = String(cm(50).divide(m(2)).multiply(100).value);
  } catch (error) {
    result = error.message;
  }
  expected = "25";
};

export const scaleLength = () => {
  tested = true;
  result = String(cm(50).multiply(100).value);
  expected = "5000";
};

export const scaleMatches = () => !tested || result === expected;
