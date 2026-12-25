import splitDateFormat from "./module.js";

let tested = false;
let result = "";
let expected = "";

export const monthHeading = () => {
  tested = true;
  result = splitDateFormat({ month: "narrow" })[0].type;
  expected = "month";
};

export const weekdayHeading = () => {
  tested = true;
  result = splitDateFormat({ weekday: "narrow" })[0].type;
  expected = "weekday";
};

export const dayNumber = () => {
  tested = true;
  result = splitDateFormat({ day: "numeric" })[0].type;
  expected = "day";
};

export const partMatchesField = () => !tested || result === expected;
