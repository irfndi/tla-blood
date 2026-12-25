import { Parser } from "./module.js";

let tested = false;
let result = "";
let expected = "";

export const westOfGreenwich = () => {
  tested = true;
  result = String(new Parser().parse("51:30:00, -0:15:00").longitude);
  expected = "-0.25";
};

export const eastOfGreenwich = () => {
  tested = true;
  result = String(new Parser().parse("51:30:00, 0:15:00").longitude);
  expected = "0.25";
};

export const longitudeMatchesSign = () => !tested || result === expected;
