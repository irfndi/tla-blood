import { format } from "./package/pkgs/core/src/format/index.ts";
import { parse } from "./package/pkgs/core/src/parse/index.ts";
import { km } from "./package/pkgs/core/src/locale/km/index.ts";

let tested = false;
let writtenDay = 0;
let usedPattern = "";
let parsedWeekday = 0;

const readWeekday = (pattern: string, day: number) => {
  const reference = new Date(0);
  reference.setUTCFullYear(2000, 0, 1);
  const date = new Date(0);
  date.setUTCFullYear(2023, 0, day);
  const written = format(date, pattern, { locale: km });
  const back = parse(written, pattern, reference, { locale: km });
  tested = true;
  writtenDay = date.getUTCDay();
  usedPattern = pattern;
  parsedWeekday = Number.isNaN(back.getTime()) ? -1 : back.getUTCDay();
};

export const checkKhmerWeekday = () => readWeekday("EEEE", 5);

export const checkKhmerFriday = () => readWeekday("EEEE", 6);

export const keepsWeekday = () => !tested || parsedWeekday === writtenDay;