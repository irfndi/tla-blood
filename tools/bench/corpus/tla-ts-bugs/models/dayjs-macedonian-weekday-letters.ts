import locale from "./module.js";
import dayjs from "dayjs";

let tested = false;
let result = "";
let expected = "";

export const monday = () => {
  tested = true;
  result = String(dayjs(1704067200000).locale(locale).format("dd").charCodeAt(1));
  expected = "1086";
};

export const tuesday = () => {
  tested = true;
  result = String(dayjs(1704153600000).locale(locale).format("dd").charCodeAt(1));
  expected = "1090";
};

export const weekdayMatchesName = () => !tested || result === expected;
