import { formatCurrency } from "./module.js";

let tested = false;
let result = "";
let expected = "";

export const tenMillionth = () => {
  tested = true;
  result = formatCurrency({ amount: 1e-7, code: "USD" })[0];
  expected = "$0.0000001";
};

export const millionth = () => {
  tested = true;
  result = formatCurrency({ amount: 1e-6, code: "USD" })[0];
  expected = "$0.000001";
};

export const decimalPrice = () => !tested || result === expected;
