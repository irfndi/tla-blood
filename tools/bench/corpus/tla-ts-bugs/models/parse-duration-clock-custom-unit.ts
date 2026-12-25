import parse from "./module.js";

parse.unit = { h: 3600000, quarter: 900000, m: 60000, s: 1000, ms: 1, decimal: ".", group: "," };

let tested = false;
let result = "";
let expected = "";

export const clockTime = () => {
  tested = true;
  result = String(parse("1:30:00", "m"));
  expected = "90";
};

export const writtenUnits = () => {
  tested = true;
  result = String(parse("1h30m", "m"));
  expected = "90";
};

export const ninetyMinutes = () => !tested || result === expected;
