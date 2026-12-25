import viVN from "./module.js";

let tested = false;
let result = "";
let expected = "";

export const dateOnly = () => {
  tested = true;
  result = viVN.Time.dateFormat;
  expected = "dd-MM-yyyy";
};

export const dateTime = () => {
  tested = true;
  result = viVN.Time.dateTimeFormat;
  expected = "HH:mm:ss dd-MM-yyyy";
};

export const timePatternMatchesMode = () => !tested || result === expected;
