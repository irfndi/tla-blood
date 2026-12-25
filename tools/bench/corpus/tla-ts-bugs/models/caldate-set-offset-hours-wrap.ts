import { CalDate } from "./package/src/CalDate.js";

const start = () => new CalDate({ year: 2000, month: 1, day: 1 });

let result = "";
let expected = "";

export const checkHourOffset = () => {
  result = start().setOffset(30, "h").toString();
  expected = "2000-01-02 06:00:00";
};

export const checkDayOffset = () => {
  result = start().setOffset(1, "d").toString();
  expected = "2000-01-02 00:00:00";
};

export const fractionalHours = () => {
  result = start().setOffset(30.2, "h").toString();
  expected = "2000-01-02 06:12:00";
};

export const negativeHours = () => {
  result = start().setOffset(-30.2, "h").toString();
  expected = "1999-12-30 17:48:00";
};

export const wholeMinutes = () => {
  result = start().setOffset(1812, "m").toString();
  expected = "2000-01-02 06:12:00";
};

export const partialDay = () => {
  result = start().setOffset(12.555, "h").toString();
  expected = "2000-01-01 12:33:17";
};

export const keepsWholeDays = () => result === expected;
