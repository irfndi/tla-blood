import { format } from "./package/pkgs/core/src/format/index.ts";
import { parse } from "./package/pkgs/core/src/parse/index.ts";
import { mn } from "./package/pkgs/core/src/locale/mn/index.ts";

let tested = false;
let usedPattern = "";
let parsedValue = 0;

const readMonth = (pattern: string, month: number) => {
  const reference = new Date(0);
  reference.setUTCFullYear(2000, 0, 1);
  const date = new Date(0);
  date.setUTCFullYear(2023, month, 15);
  const written = format(date, pattern, { locale: mn });
  const back = parse(written, pattern, reference, { locale: mn });
  tested = true;
  usedPattern = pattern;
  parsedValue = Number.isNaN(back.getTime()) ? -1 : back.getUTCMonth();
};

export const checkMongolianMonth = () => readMonth("MMM", 11);

export const checkMongolianWideMonth = () => readMonth("MMMM", 11);

export const keepsMonth = () => !tested || parsedValue === 11;