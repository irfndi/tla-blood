import { numberFormatLocale } from "./module.js";

const codes = (text: string) => text.split("").map(c => c.charCodeAt(0)).join(",");

let tested = false;
let result = "";
let expected = "";

export const variablePrecision = () => {
  tested = true;
  result = codes(numberFormatLocale({ decimal: "٫", thousands: "٬", grouping: [3], currency: ["", " ج.م."], numerals: ["٠", "١", "٢", "٣", "٤", "٥", "٦", "٧", "٨", "٩"] }).formatFloat("f")(1.25));
  expected = "1633,1643,1634,1637";
};

export const fixedPrecision = () => {
  tested = true;
  result = codes(numberFormatLocale({ decimal: "٫", thousands: "٬", grouping: [3], currency: ["", " ج.م."], numerals: ["٠", "١", "٢", "٣", "٤", "٥", "٦", "٧", "٨", "٩"] }).formatFloat(".2f")(1.25));
  expected = "1633,1643,1634,1637";
};

export const tickShowsValue = () => !tested || result === expected;
