import format from "./package/lib/index.js";

let tested = false;
let base = "";
let iso = "";

const parseOver = (baseDate: string) => {
  tested = true;
  base = baseDate;
  iso = format
    .parse("dd MM yyyy hh:mm:ss.SSSO", "31 01 2020 12:00:00.000Z", new Date(baseDate))
    .toISOString();
};

export const checkParse = () => parseOver("2021-02-15T12:00:00Z");

export const checkParseOverLongMonth = () => parseOver("2021-03-15T12:00:00Z");

export const parsesDayFirst = () => !tested || iso === "2020-01-31T12:00:00.000Z";