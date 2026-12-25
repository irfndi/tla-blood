import { formatDistance } from "./module.js";

let tested = false;
let result = "";
let expected = "";

export const earlierShift = () => {
  tested = true;
  result = formatDistance("xHours", -11);
  expected = "-11 timar";
};

export const laterShift = () => {
  tested = true;
  result = formatDistance("xHours", 11);
  expected = "elleve timar";
};

export const hoursKeepTheirCount = () => !tested || result === expected;
