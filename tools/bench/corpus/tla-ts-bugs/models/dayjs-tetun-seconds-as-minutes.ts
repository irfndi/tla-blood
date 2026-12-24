import locale from "./module.js";
import dayjs from "dayjs";
import relativeTime from "dayjs/plugin/relativeTime.js";

dayjs.extend(relativeTime);

let tested = false;
let result = "";
let expected = "";

export const tenSeconds = () => {
  tested = true;
  result = dayjs(1704067190000).locale(locale).from(dayjs(1704067200000));
  expected = "segundu balun liuba";
};

export const oneMinute = () => {
  tested = true;
  result = dayjs(1704067140000).locale(locale).from(dayjs(1704067200000));
  expected = "minutu ida liuba";
};

export const elapsedUnitMatches = () => !tested || result === expected;
