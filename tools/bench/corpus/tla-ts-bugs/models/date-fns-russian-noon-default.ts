import { localize } from "./module.js";

let tested = false;
let result = "";
let expected = "";

const noon = () => {
  try {
    return localize.dayPeriod("noon");
  } catch (error) {
    return String((error as Error).name);
  }
};

export const defaultNoon = () => {
  tested = true;
  result = noon().split("").map((letter) => letter.charCodeAt(0)).join(",");
  expected = "1087,1086,1083,1076,1077,1085,1100";
};

export const wideNoon = () => {
  tested = true;
  result = localize.dayPeriod("noon", { width: "wide" }).split("").map((letter) => letter.charCodeAt(0)).join(",");
  expected = "1087,1086,1083,1076,1077,1085,1100";
};

export const namesNoon = () => !tested || result === expected;
