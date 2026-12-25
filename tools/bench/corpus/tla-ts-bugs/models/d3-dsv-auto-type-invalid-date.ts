import autoType from "./package/src/autoType.js";

let tested = false;
let season = "";
let expected = "";
let hasExpectedType = false;

const describe = (value: unknown) =>
  value instanceof Date ? (Number.isNaN(value.getTime()) ? "Invalid Date" : value.toISOString()) : String(value);

export const readSeason = () => {
  const value = autoType({ season: "2019-20" }).season;
  tested = true;
  season = describe(value);
  expected = "2019-20";
  hasExpectedType = typeof value === "string";
};

export const readMonth = () => {
  const value = autoType({ season: "2019-12" }).season;
  tested = true;
  season = describe(value);
  expected = "2019-12-01T00:00:00.000Z";
  hasExpectedType = value instanceof Date;
};

export const seasonIsNotInvalidDate = () => !tested || (hasExpectedType && season === expected);
