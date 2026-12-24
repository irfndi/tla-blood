import locale from "./module.js";
import dayjs from "dayjs";
import relativeTime from "dayjs/plugin/relativeTime.js";

dayjs.extend(relativeTime);

let result = "";
let expected = "";

export const centuryAndOne = () => {
  result = dayjs("1924-01-01").locale(locale).from("2025-01-01");
  expected = "pred 101 letom";
};

export const centuryAndTwo = () => {
  result = dayjs("1923-01-01").locale(locale).from("2025-01-01");
  expected = "pred 102 letoma";
};

export const correctYearForm = () => result === expected;
