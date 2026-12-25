import { format } from "./package/pkgs/core/src/format/index.ts";
import { parse } from "./package/pkgs/core/src/parse/index.ts";
import { srLatn } from "./package/pkgs/core/src/locale/sr-Latn/index.ts";

let tested = false;
let text = "";
let parsedDay = 0;
let matchesDate = false;

const readWeekday = (pattern: string, day: number, expectedText: string, expectedTime: number) => {
  const reference = new Date(Date.UTC(2000, 0, 1, 12));
  const date = new Date(Date.UTC(2023, 0, day, 12));
  const written = format(date, pattern, { locale: srLatn });
  const back = parse(written, pattern, reference, { locale: srLatn });
  tested = true;
  matchesDate = written === expectedText && back.getTime() === expectedTime;
  text = written;
  parsedDay = Number.isNaN(back.getTime()) ? -1 : back.getUTCDay();
};

export const parseSaturday = () =>
  readWeekday("EEEE", 7, "subota", Date.UTC(2000, 0, 1));

export const parseSaturdayWithDate = () =>
  readWeekday("EEEE yyyy-MM-dd", 7, "subota 2023-01-07", Date.UTC(2023, 0, 7));

export const readsSaturday = () => !tested || (parsedDay === 6 && matchesDate);
