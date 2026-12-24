import msMY from "./module.js";

let tested = false;
let result = "";
let expected = "";

export const endWeek = () => {
  tested = true;
  result = msMY.DatePicker.placeholders.week[1];
  expected = "minggu tamat";
};

export const startWeek = () => {
  tested = true;
  result = msMY.DatePicker.placeholders.week[0];
  expected = "minggu mula";
};

export const namesRangeEndpoint = () => !tested || result === expected;
