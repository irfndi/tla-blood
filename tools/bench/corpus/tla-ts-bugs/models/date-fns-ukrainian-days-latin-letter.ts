import { formatDistance } from "./module.js";

let tested = false;
let result = "";
let expected = "";

export const twoDays = () => {
  tested = true;
  result = formatDistance("xDays", 2).split("").map((c) => c.charCodeAt(0)).join(",");
  expected = "50,32,1076,1085,1110";
};

export const fiveDays = () => {
  tested = true;
  result = formatDistance("xDays", 5).split("").map((c) => c.charCodeAt(0)).join(",");
  expected = "53,32,1076,1085,1110,1074";
};

export const spellsDaysInUkrainian = () => !tested || result === expected;
