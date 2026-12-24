import { JalaliDateTime } from "./module.js";

let tested = false;
let result = -1;
let expected = -1;

export const newYork = () => {
  tested = true;
  result = JalaliDateTime().dayOfWeek(new Date("2024-01-07T02:00:00Z"), "America/New_York");
  expected = 0;
};

export const tehran = () => {
  tested = true;
  result = JalaliDateTime().dayOfWeek(new Date("2024-01-07T02:00:00Z"), "Asia/Tehran");
  expected = 1;
};

export const weekdayMatchesZone = () => !tested || result === expected;
