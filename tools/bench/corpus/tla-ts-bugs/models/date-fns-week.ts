import { parseISO } from "./module.js";

let isValid = false;
let hasExtraWeek = false;

export const parse = (year: 2020 | 2021, day: 1 | 7) => {
  const result = parseISO(year + "-W53-" + day);
  isValid = !Number.isNaN(result.getTime());
  hasExtraWeek = year === 2020;
};

export const hasWeek = () => isValid === hasExtraWeek;