import { dateTime } from "./module.js";

let tested = false;
let result = "";
let expected = "";

export const nextYear = () => {
  tested = true;
  result = String(dateTime(1709164800000).add(1, "y").d);
  expected = "28";
};

export const fourYears = () => {
  tested = true;
  result = String(dateTime(1709164800000).add(4, "y").d);
  expected = "29";
};

export const lastDayOfFebruary = () => !tested || result === expected;
