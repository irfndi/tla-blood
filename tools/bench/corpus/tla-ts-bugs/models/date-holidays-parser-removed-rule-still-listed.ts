import Holidays from "./module.js";

let tested = false;
let listed = "";
let expected = "";

export const removeChristmasEve = () => {
  const calendar = new Holidays({ holidays: { US: { langs: ["en"], days: {} } } }, "US");
  calendar.setHoliday("12-24", "Christmas Eve");
  calendar.setHoliday("12-25", "Christmas Day");
  calendar.unsetRule("12-24");
  tested = true;
  listed = calendar.getRules().map(day => day.rule).join(",");
  expected = "12-25";
};

export const keepBoth = () => {
  const calendar = new Holidays({ holidays: { US: { langs: ["en"], days: {} } } }, "US");
  calendar.setHoliday("12-24", "Christmas Eve");
  calendar.setHoliday("12-25", "Christmas Day");
  tested = true;
  listed = calendar.getRules().map(day => day.rule).join(",");
  expected = "12-24,12-25";
};

export const availableRules = () => !tested || listed === expected;
