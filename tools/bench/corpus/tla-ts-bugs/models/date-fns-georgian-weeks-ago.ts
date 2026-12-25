import { formatDistance } from "./module.js";

let tested = false;
let result = "";
let expected = "";

export const weeksAgo = () => {
  tested = true;
  result = formatDistance("xWeeks", 2, { addSuffix: true, comparison: -1 }).split("").map((letter) => letter.charCodeAt(0)).join(",");
  expected = "50,32,4313,4309,4312,4320,4312,4321,32,4332,4312,4316";
};

export const weeksAhead = () => {
  tested = true;
  result = formatDistance("xWeeks", 2, { addSuffix: true, comparison: 1 }).split("").map((letter) => letter.charCodeAt(0)).join(",");
  expected = "50,32,4313,4309,4312,4320,4304,4328,4312";
};

export const weekPhraseMatchesDirection = () => !tested || result === expected;
