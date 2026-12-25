import { distinct } from "./module.js";

let tested = false;
let result = "";
let expected = "";

export const combinedKeys = () => {
  tested = true;
  result = String(distinct(["site", "day", "site"])([{site: 1, day: 1}, {site: 1, day: 2}]).length);
  expected = "2";
};

export const baseKeys = () => {
  tested = true;
  result = String(distinct(["site", "day"])([{site: 1, day: 1}, {site: 1, day: 2}]).length);
  expected = "2";
};

export const twoDays = () => !tested || result === expected;
