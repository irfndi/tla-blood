import { formatRelative } from "./module.js";

let tested = false;
let result = "";
let expected = "";

export const thisThursday = () => {
  tested = true;
  result = formatRelative("nextWeek", new Date(1736424000000), new Date(1736251200000)).split("").map((letter) => letter.charCodeAt(0)).join(",");
  expected = "20170,36913,12398,101,101,101,101,12398,112";
};

export const followingThursday = () => {
  tested = true;
  result = formatRelative("nextWeek", new Date(1736424000000), new Date(1735905600000)).split("").map((letter) => letter.charCodeAt(0)).join(",");
  expected = "32716,36913,12398,101,101,101,101,12398,112";
};

export const weekLabel = () => !tested || result === expected;
