import { CronTime } from "./module.js";

let tested = false;
let requested = 0;
let count = 0;
let error = "";

Date.now = () => 1750000000000;

export const checkYearlyDates = () => {
  tested = true;
  requested = 9;
  count = 0;
  error = "";
  try {
    count = new CronTime("0 0 1 1 *", "UTC").sendAt(9).length;
  } catch (caught) {
    const message = caught instanceof Error ? caught.message : String(caught);
    error = message.split("\n")[0] ?? "";
  }
};

export const checkEightYears = () => {
  tested = true;
  requested = 8;
  error = "";
  count = new CronTime("0 0 1 1 *", "UTC").sendAt(8).length;
};

export const listsNineYears = () => !tested || (count === requested && error === "");
