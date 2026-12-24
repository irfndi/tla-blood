import { utcParse } from "./module.js";

let date = "";
let expected = "";

export const read = (weekday: 1 | 4 | 7) => {
  const parse = utcParse("%G-W%V-%u");
  const day = parse("2024-W09-" + weekday);
  date = day.toISOString().slice(0, 10);
  expected = new Date(Date.UTC(2024, 1, 25 + weekday)).toISOString().slice(0, 10);
};

export const keepsWeekday = () => date === expected;