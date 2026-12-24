import { format } from "./package/pkgs/core/src/format/index.ts";
import { parse } from "./package/pkgs/core/src/parse/index.ts";
import { kk } from "./package/pkgs/core/src/locale/kk/index.ts";

let tested = false;
let usedPattern = "";
let parsedValue = 0;

const readMonth = (pattern: string, month: number) => {
  const reference = new Date(0);
  reference.setUTCFullYear(2000, 0, 1);
  const date = new Date(0);
  date.setUTCFullYear(2023, month, 15);
  const written = format(date, pattern, { locale: kk });
  const back = parse(written, pattern, reference, { locale: kk });
  tested = true;
  usedPattern = pattern;
  parsedValue = Number.isNaN(back.getTime()) ? -1 : back.getUTCMonth();
};

export const checkKazakhMonth = () => readMonth("MMMM", 5);

export const checkKazakhAbbreviatedMonth = () => readMonth("MMM", 5);

export const keepsMonth = () => !tested || parsedValue === 5;