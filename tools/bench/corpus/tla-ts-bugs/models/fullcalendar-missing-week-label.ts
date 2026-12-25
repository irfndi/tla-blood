import { DateEnv, NativeDateFormatter, joinDateTimeFormatParts } from "./module.js";
import en from "fullcalendar/locales/en";

let tested = false;
let result = "";
let expected = "";

const formatWeek = (week: "long" | "numeric") => {
  const env = new DateEnv({
    timeZone: "UTC",
    calendarSystem: "gregory",
    locale: {
      codeArg: "en",
      codes: ["en"],
      week: en.week,
      simpleNumberFormat: new Intl.NumberFormat("en"),
      options: en,
    },
  });
  const date = new Date(Date.UTC(2025, 0, 1));
  const formatter = new NativeDateFormatter({ week });
  return joinDateTimeFormatParts(env.formatToParts(date, formatter));
};

export const longWeek = () => {
  tested = true;
  result = formatWeek("long");
  expected = "Week 1";
};

export const numericWeek = () => {
  tested = true;
  result = formatWeek("numeric");
  expected = "1";
};

export const usesWeekLabel = () => !tested || result === expected;
