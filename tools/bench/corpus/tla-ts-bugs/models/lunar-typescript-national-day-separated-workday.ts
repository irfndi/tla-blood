import { HolidayUtil } from "./module.js";

let tested = false;
let result = "";
let expected = "";

export const nationalDay = () => {
  tested = true;
  result = String(HolidayUtil.getHolidaysByTarget('2026-10-01').length);
  expected = "9";
};

export const newYear = () => {
  tested = true;
  result = String(HolidayUtil.getHolidaysByTarget('2024-01-01').length);
  expected = "3";
};

export const completeSchedule = () => !tested || result === expected;
