import { ro } from "./module.js";

let tested = false;
let result = "";
let expected = "";

export const nextSecond = () => {
  tested = true;
  result = ro.nextSecond.split("").map(c => c.charCodeAt(0)).join("-");
  expected = "83-101-99-117-110-100-97-32-117-114-109-259-116-111-97-114-101";
};

export const previousSecond = () => {
  tested = true;
  result = ro.prevSecond.split("").map(c => c.charCodeAt(0)).join("-");
  expected = "83-101-99-117-110-100-97-32-112-114-101-99-101-100-101-110-116-259";
};

export const directionMatches = () => !tested || result === expected;
