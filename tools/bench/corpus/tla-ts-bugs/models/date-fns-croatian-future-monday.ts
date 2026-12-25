import { formatRelative } from "./module.js";

let tested = false;
let result = "";
let expected = "";

export const futureMonday = () => {
  tested = true;
  result = formatRelative("nextWeek", new Date(946890000000), new Date(946717200000)).split("").map((letter) => letter.charCodeAt(0)).join(",");
  expected = "39,105,100,117,263,105,39,32,69,69,69,69,32,39,117,39,32,112";
};

export const pastMonday = () => {
  tested = true;
  result = formatRelative("lastWeek", new Date(946285200000), new Date(946717200000)).split("").map((letter) => letter.charCodeAt(0)).join(",");
  expected = "39,112,114,111,353,108,105,39,32,69,69,69,69,32,39,117,39,32,112";
};

export const adjectiveMatchesDirection = () => !tested || result === expected;
