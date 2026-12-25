import { formatISODuration } from "./module.js";

let tested = false;
let result = "";
let expected = "";

export const withWeek = () => {
  tested = true;
  result = formatISODuration({ weeks: 1, days: 2, hours: 4 });
  expected = "P0Y0M9DT4H0M0S";
};

export const asDays = () => {
  tested = true;
  result = formatISODuration({ days: 9, hours: 4 });
  expected = "P0Y0M9DT4H0M0S";
};

export const estimatePreserved = () => !tested || result === expected;
