import iterStep from "./module.js";

let tested = false;
let result = "";
let expected = "";

export const rising = () => {
  tested = true;
  result = Object.is(iterStep(-0, 1, 3).next().value, -0) ? "-0" : "0";
  expected = "-0";
};

export const falling = () => {
  tested = true;
  result = Object.is(iterStep(-0, -1, 3).next().value, -0) ? "-0" : "0";
  expected = "-0";
};

export const preservesStart = () => !tested || result === expected;
