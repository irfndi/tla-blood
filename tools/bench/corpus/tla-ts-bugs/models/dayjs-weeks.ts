import duration from "./module.js";
import dayjs from "dayjs";

const clockless = Object.assign((date?: string) => dayjs(date === undefined ? 0 : date), dayjs);
duration(undefined, dayjs(0).constructor, clockless);

let days = 0;
let expected = 0;

export const move = (iso: boolean, subtract: boolean) => {
  const start = dayjs("2024-01-01");
  const week = iso ? clockless.duration("P1W") : clockless.duration({ weeks: 1 });
  days = (subtract ? start.subtract(week) : start.add(week)).diff(start, "day");
  expected = subtract ? -7 : 7;
};

export const addSevenDays = () => {
  const start = dayjs("2024-01-01");
  days = start.add(clockless.duration({ days: 7 })).diff(start, "day");
  expected = 7;
};

export const movesOneWeek = () => days === expected;
