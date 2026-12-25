import formatNumber from "./module.js";

let tested = false;
let result = "";
let expected = "";

export const loss = () => {
  tested = true;
  result = formatNumber(-1000, { style: "rc" }).replace(" ", "<NBSP>");
  expected = "-1000";
};

export const gain = () => {
  tested = true;
  result = formatNumber(1000, { style: "rc" }).replace(" ", "<NBSP>");
  expected = "1000";
};

export const fourDigitsStayTogether = () => !tested || result === expected;
