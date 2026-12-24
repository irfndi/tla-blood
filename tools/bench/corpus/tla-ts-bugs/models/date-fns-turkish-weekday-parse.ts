import { format } from "./package/pkgs/core/src/format/index.ts";
import { parse } from "./package/pkgs/core/src/parse/index.ts";
import { tr } from "./package/pkgs/core/src/locale/tr/index.ts";

let tested = false;
let text = "";
let parsedDay = 0;

const readWeekday = (pattern: string, day: number) => {
  const reference = new Date(0);
  reference.setUTCFullYear(2000, 0, 1);
  const date = new Date(0);
  date.setUTCFullYear(2023, 0, day);
  const written = format(date, pattern, { locale: tr });
  const back = parse(written, pattern, reference, { locale: tr });
  tested = true;
  text = written;
  parsedDay = Number.isNaN(back.getTime()) ? -1 : back.getUTCDay();
};

export const checkTurkishWeekday = () => readWeekday("EEE", 2);

export const checkTurkishWideWeekday = () => readWeekday("EEEE", 2);

export const keepsDay = () => !tested || parsedDay === 1;