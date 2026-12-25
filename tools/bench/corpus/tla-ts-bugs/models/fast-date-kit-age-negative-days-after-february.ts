import { age } from "./module.js";

const describe = (value) => [value.years, value.months, value.days].join("/");

let tested = false;
let result = "";
let expected = "";

export const beforeAnniversary = () => {
  tested = true;
  result = describe(age("2025-01-31", "2025-03-01"));
  expected = "0/0/29";
};

export const onAnniversary = () => {
  tested = true;
  result = describe(age("2025-01-31", "2025-03-03"));
  expected = "0/1/0";
};

export const ageMatchesCalendar = () => !tested || result === expected;
