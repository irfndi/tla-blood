import { formatDistance } from "./module.js";

let tested = false;
let result = "";
let expected = "";

export const approximateMonths = () => {
  tested = true;
  result = formatDistance("aboutXMonths", 2).split("").map((c) => c.charCodeAt(0)).join(",");
  expected = "1086,1082,1086,1083,1091,32,50,32,1084,1077,1089,1077,1094,1080";
};

export const exactMonths = () => {
  tested = true;
  result = formatDistance("xMonths", 2).split("").map((c) => c.charCodeAt(0)).join(",");
  expected = "50,32,1084,1077,1089,1077,1094,1080";
};

export const keepsMonthUnit = () => !tested || result === expected;
