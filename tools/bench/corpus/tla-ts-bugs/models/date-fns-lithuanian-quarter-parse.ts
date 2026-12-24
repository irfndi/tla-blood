import { format } from "./package/pkgs/core/src/format/index.ts";
import { parse } from "./package/pkgs/core/src/parse/index.ts";
import { lt } from "./package/pkgs/core/src/locale/lt/index.ts";

let tested = false;
let text = "";
let parsedQuarter = 0;

const readQuarter = (pattern: string) => {
  const reference = new Date(0);
  reference.setUTCFullYear(2000, 0, 1);
  const date = new Date(0);
  date.setUTCFullYear(2023, 0, 15);
  const written = format(date, pattern, { locale: lt });
  const back = parse(written, pattern, reference, { locale: lt });
  tested = true;
  text = written;
  parsedQuarter = Number.isNaN(back.getTime()) ? -1 : Math.floor(back.getUTCMonth() / 3);
};

export const checkLithuanianQuarter = () => readQuarter("QQQ");

export const checkLithuanianNumericQuarter = () => readQuarter("Q");

export const keepsQuarter = () => !tested || parsedQuarter === 0;