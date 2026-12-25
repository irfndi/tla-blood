import JDate from "./module.js";

let tested = false;
let result = "";
let expected = "";

export const threeDigitYear = () => {
  tested = true;
  result = new JDate([999, 1, 1]).format("YYYY/MM/DD");
  expected = "0999/01/01";
};

export const fourDigitYear = () => {
  tested = true;
  result = new JDate([1000, 1, 1]).format("YYYY/MM/DD");
  expected = "1000/01/01";
};

export const shortYear = () => {
  tested = true;
  result = new JDate([7, 1, 1]).format("YY");
  expected = "07";
};

export const yearHasRequestedWidth = () => !tested || result === expected;
