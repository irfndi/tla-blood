import businessDays from "./module.js";
import dayjs from "dayjs";

dayjs.extend(businessDays, { workingWeekdays: [1] });

let tested = false;
let result = "";
let expected = "";

export const fromMonday = () => {
  tested = true;
  result = dayjs("2025-01-06").nextBusinessDay().format("YYYY-MM-DD");
  expected = "2025-01-13";
};

export const fromTuesday = () => {
  tested = true;
  result = dayjs("2025-01-07").nextBusinessDay().format("YYYY-MM-DD");
  expected = "2025-01-13";
};

export const previousMonday = () => {
  tested = true;
  result = dayjs("2025-01-06").prevBusinessDay().format("YYYY-MM-DD");
  expected = "2024-12-30";
};

export const matchesSchedule = () => !tested || result === expected;
