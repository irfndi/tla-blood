import Complex from "./module.js";

let tested = false;
let result = "";
let expected = "";

export const squareNegative = () => {
  tested = true;
  result = String(new Complex(-2, 0).pow(2).valueOf());
  expected = "4";
};

export const squarePositive = () => {
  tested = true;
  result = String(new Complex(2, 0).pow(2).valueOf());
  expected = "4";
};

export const realSquare = () => !tested || result === expected;
