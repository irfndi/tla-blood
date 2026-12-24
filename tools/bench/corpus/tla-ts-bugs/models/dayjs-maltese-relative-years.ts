import locale from "./module.js";
import dayjs from "dayjs";
import relativeTime from "dayjs/plugin/relativeTime.js";

dayjs.extend(relativeTime);

let tested = false;
let result = "";
let expected = "";

export const fiveYearsAgo = () => {
  tested = true;
  result = dayjs(1546300800000).locale(locale).from(dayjs(1704067200000));
  expected = "5 snin ilu";
};

export const oneYearAgo = () => {
  tested = true;
  result = dayjs(1672531200000).locale(locale).from(dayjs(1704067200000));
  expected = "sena ilu";
};

export const readTemplate = () => {
  tested = true;
  const years = locale.relativeTime.yy;
  result = typeof years === "string" && years.includes("%d") ? "template" : "missing";
  expected = "template";
};

export const yearLabelMatchesCount = () => !tested || result === expected;
