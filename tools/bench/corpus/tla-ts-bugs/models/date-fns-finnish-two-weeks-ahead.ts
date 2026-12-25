import { formatDistance } from "./module.js";

let tested = false;
let result = "";
let expected = "";

export const twoWeeksAhead = () => {
  tested = true;
  result = formatDistance("xWeeks", 2, { addSuffix: true, comparison: 1 });
  expected = "2 viikon kuluttua";
};

export const oneWeekAhead = () => {
  tested = true;
  result = formatDistance("xWeeks", 1, { addSuffix: true, comparison: 1 });
  expected = "viikon kuluttua";
};

export const futureWeekUsesGenitive = () => !tested || result === expected;
