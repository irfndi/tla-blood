import { formatDistance } from "./module.js";

let tested = false;
let result = "";
let expected = "";

export const twelveYearsAgo = () => {
  tested = true;
  result = formatDistance("xYears", 12, { addSuffix: true, comparison: -1 });
  expected = "12-il sena ilu";
};

export const sixYearsAgo = () => {
  tested = true;
  result = formatDistance("xYears", 6, { addSuffix: true, comparison: -1 });
  expected = "6 snin ilu";
};

export const pastYearsUseTheRightForm = () => !tested || result === expected;
