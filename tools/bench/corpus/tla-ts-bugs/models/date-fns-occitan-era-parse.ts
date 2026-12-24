import { format } from "./package/pkgs/core/src/format/index.ts";
import { parse } from "./package/pkgs/core/src/parse/index.ts";
import { oc } from "./package/pkgs/core/src/locale/oc/index.ts";

let tested = false;
let usedPattern = "";
let parsedYear = 0;

const readYear = (pattern: string) => {
  const reference = new Date(0);
  reference.setUTCFullYear(2000, 5, 15);
  const date = new Date(0);
  date.setUTCFullYear(2023, 5, 15);
  const written = format(date, pattern, { locale: oc });
  const back = parse(written, pattern, reference, { locale: oc });
  tested = true;
  usedPattern = pattern;
  parsedYear = Number.isNaN(back.getTime()) ? -9999 : back.getUTCFullYear();
};

export const checkOccitanEra = () => readYear("G y");

export const checkOccitanWideEra = () => readYear("GGGG y");

export const keepsYear = () => !tested || parsedYear === 2023;