import { format } from "./package/pkgs/core/src/format/index.ts";
import { parse } from "./package/pkgs/core/src/parse/index.ts";
import { az } from "./package/pkgs/core/src/locale/az/index.ts";

let tested = false;
let usedPattern = "";
let parsedQuarter = 0;

const readQuarter = (pattern: string, month: number) => {
  const reference = new Date(0);
  reference.setUTCFullYear(2000, 0, 1);
  const date = new Date(0);
  date.setUTCFullYear(2023, month, 15);
  const written = format(date, pattern, { locale: az });
  const back = parse(written, pattern, reference, { locale: az });
  tested = true;
  usedPattern = pattern;
  parsedQuarter = Number.isNaN(back.getTime()) ? -1 : Math.floor(back.getUTCMonth() / 3);
};

export const checkAzerbaijaniQuarter = () => readQuarter("QQQQ", 6);

export const checkAzerbaijaniAbbreviatedQuarter = () => readQuarter("QQQ", 6);

export const keepsQuarter = () => !tested || parsedQuarter === 2;