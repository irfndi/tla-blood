import { format } from "./package/pkgs/core/src/format/index.ts";
import { parse } from "./package/pkgs/core/src/parse/index.ts";
import { hy } from "./package/pkgs/core/src/locale/hy/index.ts";

let tested = false;
let usedPattern = "";
let parsedMonth = 0;

const readMonth = (pattern: string) => {
  const reference = new Date(0);
  reference.setUTCFullYear(2000, 0, 1);
  const date = new Date(0);
  date.setUTCFullYear(2023, 5, 15);
  const written = format(date, pattern, { locale: hy });
  const back = parse(written, pattern, reference, { locale: hy });
  tested = true;
  usedPattern = pattern;
  parsedMonth = Number.isNaN(back.getTime()) ? -1 : back.getUTCMonth();
};

export const checkArmenianMonth = () => readMonth("MMMM");

export const checkArmenianNumericMonth = () => readMonth("MM");

export const keepsMonth = () => !tested || parsedMonth === 5;