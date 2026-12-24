import { format } from "./package/pkgs/core/src/format/index.ts";
import { parse } from "./package/pkgs/core/src/parse/index.ts";
import { hi } from "./package/pkgs/core/src/locale/hi/index.ts";

let usedPattern = "";
let expectedQuarter = 0;
let parsedQuarter = 0;

const readQuarter = (pattern: string, quarter: number) => {
  const reference = new Date(0);
  reference.setUTCFullYear(2000, 0, 1);
  const date = new Date(0);
  date.setUTCFullYear(2023, (quarter - 1) * 3, 15);
  const text = format(date, pattern, { locale: hi });
  const back = parse(text, pattern, reference, { locale: hi });
  usedPattern = pattern;
  expectedQuarter = quarter;
  parsedQuarter = Number.isNaN(back.getTime()) ? -1 : Math.floor(back.getUTCMonth() / 3) + 1;
};

export const checkHindiQuarter = () => readQuarter("QQQQ", 1);
export const checkSecond = () => readQuarter("QQQQ", 2);
export const checkThird = () => readQuarter("QQQQ", 3);
export const checkFourth = () => readQuarter("QQQQ", 4);
export const checkAbbreviation = () => readQuarter("QQQ", 1);

export const keepsQuarter = () => parsedQuarter === expectedQuarter;