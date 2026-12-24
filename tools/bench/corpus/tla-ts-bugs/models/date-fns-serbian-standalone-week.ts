import { formatDistance } from "./module.js";

let tested = false;
let result = "";
let expected = "";

export const trialLength = () => {
  tested = true;
  result = formatDistance("xWeeks", 1).split("").map((letter) => letter.charCodeAt(0)).join(",");
  expected = "49,32,1085,1077,1076,1077,1113,1072";
};

export const trialReminder = () => {
  tested = true;
  result = formatDistance("xWeeks", 1, { addSuffix: true, comparison: 1 }).split("").map((letter) => letter.charCodeAt(0)).join(",");
  expected = "1079,1072,32,49,32,1085,1077,1076,1077,1113,1091";
};

export const weekLabelMatchesContext = () => !tested || result === expected;
