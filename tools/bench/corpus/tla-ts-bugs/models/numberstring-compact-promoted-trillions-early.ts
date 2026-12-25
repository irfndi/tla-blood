import { compact } from "./module.js";

let tested = false;
let result = "";
let expected = "";

export const belowMidpoint = () => {
  tested = true;
  result = compact("999949999999999.99");
  expected = "999.9T";
};

export const atMidpoint = () => {
  tested = true;
  result = compact("999950000000000.00");
  expected = "1Qa";
};

export const correctScale = () => !tested || result === expected;
