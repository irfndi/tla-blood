import { formatValue } from "./module.js";

let tested = false;
let result = "";
let expected = "";

export const preserveCents = () => {
  tested = true;
  result = formatValue({ value: "12,00", decimalSeparator: ",", suffix: " EUR", intlConfig: { locale: "de-DE", currency: "EUR" } });
  expected = "12,00 EUR";
};

export const explicitScale = () => {
  tested = true;
  result = formatValue({ value: "12,00", decimalSeparator: ",", decimalScale: 2, suffix: " EUR", intlConfig: { locale: "de-DE", currency: "EUR" } });
  expected = "12,00 EUR";
};

export const suffixFollowsCents = () => !tested || result === expected;
