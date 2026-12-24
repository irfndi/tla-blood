import { toCurrency } from "./package/src/lt-LT.js";

const codes = (text: string) => text.split("").map(c => c.charCodeAt(0)).join(",");

let tested = false;
let result = "";
let expected = "";

export const largeCount = () => {
  tested = true;
  result = codes(toCurrency(10000000000000001n));
  expected = codes("dešimt kvadrilijonų vienas euras");
};

export const smallCount = () => {
  tested = true;
  result = codes(toCurrency(21n));
  expected = codes("dvidešimt vienas euras");
};

export const unitMatchesCount = () => !tested || result === expected;
