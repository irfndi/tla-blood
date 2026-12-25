import { da } from "./module.js";

let tested = false;
let result = "";
let expected = "";

export const firstHeader = () => {
  tested = true;
  result = da.dayNamesMin[da.firstDayOfWeek].split("").map(c => c.charCodeAt(0)).join("-");
  expected = "77-97";
};

export const sundayName = () => {
  tested = true;
  result = da.dayNamesMin[0].split("").map(c => c.charCodeAt(0)).join("-");
  expected = "83-248";
};

export const weekStartsMonday = () => !tested || result === expected;
