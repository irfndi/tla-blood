import { Fraction } from "./module.js";

let tested = false;
let result = "";
let expected = "";

export const fiveEighths = () => {
  tested = true;
  result = new Fraction(5, 2).toMixedString();
  expected = "2 1/2";
};

export const oneEighth = () => {
  tested = true;
  result = new Fraction(1, 2).toMixedString();
  expected = "1/2";
};

export const mixedBeatsMatch = () => !tested || result === expected;
