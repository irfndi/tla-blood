import { differenceInCalendarDays } from "./module.js";

let tested = false;
let result = "";
let expected = "";

export const yearZero = () => {
  tested = true;
  result = String(differenceInCalendarDays("0000-03-01T12:00:00", "0000-02-29T12:00:00"));
  expected = "1";
};

export const yearTwoThousand = () => {
  tested = true;
  result = String(differenceInCalendarDays("2000-03-01T12:00:00", "2000-02-29T12:00:00"));
  expected = "1";
};

export const nextDay = () => !tested || result === expected;
