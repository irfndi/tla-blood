import iterUnitspace from "./module.js";

let tested = false;
let result = "";
let expected = "";

export const decimalWindow = () => {
  tested = true;
  result = JSON.stringify(Array.from(iterUnitspace(0.3, 0.3)));
  expected = "[0.3]";
};

export const halfWindow = () => {
  tested = true;
  result = JSON.stringify(Array.from(iterUnitspace(0.5, 0.5)));
  expected = "[0.5]";
};

export const includesStart = () => !tested || result === expected;
