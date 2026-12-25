import faIR from "./module.js";

let tested = false;
let result = "";
let expected = "";

export const quarter = () => {
  tested = true;
  result = faIR.DatePicker.quarterFormat.split("").map((letter) => letter.charCodeAt(0)).join(",");
  expected = "1587,1607,32,1605,1575,1607,1607,32,113,32,121,121,121,121";
};

export const month = () => {
  tested = true;
  result = faIR.DatePicker.monthTypeFormat.split("").map((letter) => letter.charCodeAt(0)).join(",");
  expected = "77,77,47,121,121,121,121";
};

export const patternMatchesPeriod = () => !tested || result === expected;
