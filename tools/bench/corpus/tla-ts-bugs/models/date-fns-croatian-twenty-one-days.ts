import { formatDistance } from "./module.js";

let tested = false;
let result = "";
let expected = "";

export const twentyOneDays = () => {
  tested = true;
  result = formatDistance("xDays", 21, { addSuffix: true, comparison: 1 }).split("").map((c) => c.charCodeAt(0)).join(",");
  expected = "122,97,32,50,49,32,100,97,110";
};

export const elevenDays = () => {
  tested = true;
  result = formatDistance("xDays", 11, { addSuffix: true, comparison: 1 }).split("").map((c) => c.charCodeAt(0)).join(",");
  expected = "122,97,32,49,49,32,100,97,110,97";
};

export const usesCroatianDayForm = () => !tested || result === expected;
