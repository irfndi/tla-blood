import { join } from "./module.js";

let tested = false;
let result = "";
let expected = "";

export const blankHeading = () => {
  tested = true;
  result = join("|", ["", "East", "West"]);
  expected = "|East|West";
};

export const namedHeading = () => {
  tested = true;
  result = join("|", ["Date", "East", "West"]);
  expected = "Date|East|West";
};

export const preservesColumns = () => !tested || result === expected;
