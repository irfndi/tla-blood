import { format } from "./package/pkgs/core/src/format/index.ts";
import { parse } from "./package/pkgs/core/src/parse/index.ts";
import { hr } from "./package/pkgs/core/src/locale/hr/index.ts";

let tested = false;
let text = "";
let parsedValue = 0;
let matchesDate = false;

const readWeekday = (pattern: string, day: number, expectedText: string, expectedTime: number) => {
  const reference = new Date(0);
  reference.setUTCFullYear(2000, 0, 1);
  const date = new Date(0);
  date.setUTCFullYear(2023, 0, day);
  const written = format(date, pattern, { locale: hr });
  const back = parse(written, pattern, reference, { locale: hr });
  tested = true;
  matchesDate = written === expectedText && back.getTime() === expectedTime;
  text = written;
  parsedValue = Number.isNaN(back.getTime()) ? -1 : back.getUTCDay();
};

export const checkCroatianWeekday = () =>
  readWeekday("EEEE", 1, "nedjelja", Date.UTC(2000, 0, 2));

export const checkCroatianDate = () =>
  readWeekday("EEEE yyyy-MM-dd", 1, "nedjelja 2023-01-01", Date.UTC(2023, 0, 1));

export const keepsWeekday = () => !tested || (parsedValue === 0 && matchesDate);
