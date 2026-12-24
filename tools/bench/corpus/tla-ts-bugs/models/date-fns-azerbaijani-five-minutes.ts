import { formatDistance } from "./module.js";

let tested = false;
let result = "";
let expected = "";

export const fiveMinutes = () => {
  tested = true;
  result = formatDistance("lessThanXMinutes", 5).replaceAll("ə", "{0259}");
  expected = "5 d{0259}qiq{0259}d{0259}n az";
};

export const oneMinute = () => {
  tested = true;
  result = formatDistance("lessThanXMinutes", 1).replaceAll("ə", "{0259}");
  expected = "bir d{0259}qiq{0259}d{0259}n az";
};

export const minuteLimitHasOneCount = () => !tested || result === expected;
