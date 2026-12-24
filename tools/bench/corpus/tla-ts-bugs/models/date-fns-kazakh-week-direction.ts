import { formatDistance } from "./module.js";

let tested = false;
let result = "";
let expected = "";

export const futureWeeks = () => {
  tested = true;
  result = formatDistance("xWeeks", 2, { addSuffix: true, comparison: 1 }).split("").map((letter) => letter.charCodeAt(0)).join(",");
  expected = "50,32,1072,1087,1090,1072,1076,1072,1085,32,1082,1077,1081,1110,1085";
};

export const plainWeeks = () => {
  tested = true;
  result = formatDistance("xWeeks", 2).split("").map((letter) => letter.charCodeAt(0)).join(",");
  expected = "50,32,1072,1087,1090,1072";
};

export const weekLabelMatchesOptions = () => !tested || result === expected;
