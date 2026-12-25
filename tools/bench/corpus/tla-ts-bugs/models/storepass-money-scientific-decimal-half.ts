import { Money, defineCurrency } from "./module.js";

let tested = false;
let result = "";
let expected = "";

export const halfUnit = () => {
  tested = true;
  result = String(Money.fromNumber(defineCurrency("CREDIT", 8), 0.000000025).toMinor());
  expected = "3";
};

export const wholeUnits = () => {
  tested = true;
  result = String(Money.fromNumber(defineCurrency("CREDIT", 8), 0.00000002).toMinor());
  expected = "2";
};

export const minorUnitsMatch = () => !tested || result === expected;
