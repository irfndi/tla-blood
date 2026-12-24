import locale from "./module.js";

let tested = false;
let result = "";
let expected = "";

export const read_decadeSelect = () => {
  tested = true;
  result = encodeURIComponent(locale.decadeSelect);
  expected = encodeURIComponent("ជ្រើសរើសទសវត្សរ៍");
};

export const read_yearSelect = () => {
  tested = true;
  result = encodeURIComponent(locale.yearSelect);
  expected = encodeURIComponent("ជ្រើសរើសឆ្នាំ");
};

export const promptNamesPeriod = () => !tested || result === expected;
