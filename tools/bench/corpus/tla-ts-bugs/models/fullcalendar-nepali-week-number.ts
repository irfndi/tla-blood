import ne from "./module.js";
import { weekOfYear } from "@full-ui/headless-calendar";

let tested = false;
let result = 0;
let expected = 0;

export const localWeek = () => {
  tested = true;
  result = weekOfYear(new Date(Date.UTC(2025, 0, 1)), ne.week.dow, ne.week.doy);
  expected = 1;
};

export const isoWeek = () => {
  tested = true;
  result = weekOfYear(new Date(Date.UTC(2025, 0, 1)), 1, 4);
  expected = 1;
};

export const januaryFirstIsWeekOne = () => !tested || result === expected;
