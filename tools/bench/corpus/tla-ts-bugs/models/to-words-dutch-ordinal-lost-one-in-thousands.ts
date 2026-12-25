import { toOrdinal } from "./module.js";

let tested = false;
let result = "";
let expected = "";

export const nextThousand = () => {
  tested = true;
  result = toOrdinal(101000);
  expected = "Honderdeenduizendste";
};

export const hundredThousand = () => {
  tested = true;
  result = toOrdinal(100000);
  expected = "Honderdduizendste";
};

export const rankMatches = () => !tested || result === expected;
