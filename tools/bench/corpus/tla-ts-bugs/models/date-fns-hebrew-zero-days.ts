import { formatDistance } from "./module.js";

let tested = false;
let result = "";
let expected = "";

export const zeroDays = () => {
  tested = true;
  result = formatDistance("xDays", 0, { addSuffix: true, comparison: 1 }).split("").map((letter) => letter.charCodeAt(0)).join(",");
  expected = "1489,1506,1493,1491,32,48,32,1497,1502,1497,1501";
};

export const twoDays = () => {
  tested = true;
  result = formatDistance("xDays", 2, { addSuffix: true, comparison: 1 }).split("").map((letter) => letter.charCodeAt(0)).join(",");
  expected = "1502,1495,1512,1514,1497,1497,1501";
};

export const futureDayCountMatches = () => !tested || result === expected;
