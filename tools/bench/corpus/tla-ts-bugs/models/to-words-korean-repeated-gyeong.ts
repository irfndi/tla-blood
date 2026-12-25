import { ToWords } from "./module.js";

let tested = false;
let result = "";
let expected = "";

export const twelveGroups = () => {
  tested = true;
  result = encodeURIComponent(new ToWords().convert("120000000000000000"));
  expected = "%EC%8B%AD%EC%9D%B4%EA%B2%BD";
};

export const twoGroups = () => {
  tested = true;
  result = encodeURIComponent(new ToWords().convert("20000000000000000"));
  expected = "%EC%9D%B4%EA%B2%BD";
};

export const groupSpelledOnce = () => !tested || result === expected;
