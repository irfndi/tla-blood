import { formatDistance } from "./module.js";

let tested = false;
let result = "";
let expected = "";

export const approximateHours = () => {
  tested = true;
  result = formatDistance("aboutXHours", 2).split("").map((letter) => letter.charCodeAt(0)).join(",");
  expected = "109,117,32,50,32,117,97,105,114,32,100,101,32,116,104,236,100,101";
};

export const exactHours = () => {
  tested = true;
  result = formatDistance("xHours", 2).split("").map((letter) => letter.charCodeAt(0)).join(",");
  expected = "50,32,117,97,105,114,32,100,101,32,116,104,236,100,101";
};

export const twoHourFormMatches = () => !tested || result === expected;
