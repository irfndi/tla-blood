import { currencyToWords } from "./module.js";

let tested = false;
let result = "";
let expected = "";

export const oneThousand = () => {
  tested = true;
  result = encodeURIComponent(currencyToWords(1000, "SAR", {case: "accusative"}));
  expected = "%D8%A3%D9%84%D9%81%20%D8%B1%D9%8A%D8%A7%D9%84%20%D8%B3%D8%B9%D9%88%D8%AF%D9%8A";
};

export const elevenThousand = () => {
  tested = true;
  result = encodeURIComponent(currencyToWords(11000, "SAR", {case: "accusative"}));
  expected = "%D8%A3%D8%AD%D8%AF%20%D8%B9%D8%B4%D8%B1%20%D8%A3%D9%84%D9%81%20%D8%B1%D9%8A%D8%A7%D9%84%20%D8%B3%D8%B9%D9%88%D8%AF%D9%8A";
};

export const scaleBeforeCurrency = () => !tested || result === expected;
