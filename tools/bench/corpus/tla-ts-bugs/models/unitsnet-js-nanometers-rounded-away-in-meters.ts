import { Length, LengthUnits } from "./module.js";

let tested = false;
let result = "";
let expected = "";

export const extendDigits = () => {
  tested = true;
  result = Length.FromNanometers(10).toString(LengthUnits.Meters, { fractionalDigits: 2, extendDigitsToFirstFraction: true });
  expected = "1e-8 m";
};

export const fixedDigits = () => {
  tested = true;
  result = Length.FromNanometers(10).toString(LengthUnits.Meters, { fractionalDigits: 2, extendDigitsToFirstFraction: false });
  expected = "0 m";
};

export const lengthMatchesPrecision = () => !tested || result === expected;
