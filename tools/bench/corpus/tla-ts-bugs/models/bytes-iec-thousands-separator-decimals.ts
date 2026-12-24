import bytes from "./package/index.js";

let expected = "";
let text = "";

export const checkSeparator = () => {
  expected = "1,234.5678B";
  text = bytes.format(1234.5678, { unit: "B", decimalPlaces: 4, thousandsSeparator: "," });
};

export const checkWholeNumber = () => {
  expected = "1,234,567B";
  text = bytes.format(1234567, { unit: "B", thousandsSeparator: "," });
};

export const separatorSkipsDecimals = () => text === expected;
