import { format } from "./package/pkgs/core/src/format/index.ts";
import { parse } from "./package/pkgs/core/src/parse/index.ts";
import { ckb } from "./package/pkgs/core/src/locale/ckb/index.ts";

let tested = false;
let usedPattern = "";
let parsedValue = 0;
let matchesDate = false;

const readWeekday = (pattern: string, day: number, expectedText: string, expectedTime: number) => {
  const reference = new Date(0);
  reference.setUTCFullYear(2000, 0, 1);
  const date = new Date(0);
  date.setUTCFullYear(2023, 0, day);
  const written = format(date, pattern, { locale: ckb });
  const back = parse(written, pattern, reference, { locale: ckb });
  tested = true;
  matchesDate = written === expectedText && back.getTime() === expectedTime;
  usedPattern = pattern;
  parsedValue = Number.isNaN(back.getTime()) ? -1 : back.getUTCDay();
};

export const checkKurdishWeekday = () =>
  readWeekday("EEEE", 5, "پێنج شەمە", Date.UTC(1999, 11, 30));

export const checkKurdishDate = () =>
  readWeekday("EEEE yyyy-MM-dd", 5, "پێنج شەمە 2023-01-05", Date.UTC(2023, 0, 5));

export const keepsWeekday = () => !tested || (parsedValue === 4 && matchesDate);
