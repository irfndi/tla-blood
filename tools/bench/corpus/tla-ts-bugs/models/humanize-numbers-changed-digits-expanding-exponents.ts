import { avoidExponentialNotation } from "./module.js";

let tested = false;
let result = "";
let expected = "";

export const power23 = () => {
  tested = true;
  result = avoidExponentialNotation(1e23);
  expected = "100000000000000000000000";
};

export const power21 = () => {
  tested = true;
  result = avoidExponentialNotation(1e21);
  expected = "1000000000000000000000";
};

export const powerHasExpectedZeros = () => !tested || result === expected;
