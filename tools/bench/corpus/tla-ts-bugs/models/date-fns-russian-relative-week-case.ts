import { formatDistance } from "./module.js";

let tested = false;
let result = "";
let expected = "";

export const nextWeek = () => {
  tested = true;
  result = formatDistance("xWeeks", 1, { addSuffix: true, comparison: 1 }).split("").map((c) => c.charCodeAt(0)).join(",");
  expected = "1095,1077,1088,1077,1079,32,49,32,1085,1077,1076,1077,1083,1102";
};

export const weekDuration = () => {
  tested = true;
  result = formatDistance("xWeeks", 1).split("").map((c) => c.charCodeAt(0)).join(",");
  expected = "49,32,1085,1077,1076,1077,1083,1103";
};

export const usesWeekCase = () => !tested || result === expected;
