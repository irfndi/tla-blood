import locale from "./package/src/lang/is.ts";

const units = (s: string) => s.split("").map(c => c.charCodeAt(0)).join(",");

let pattern = "";
let expected = "";

export const twentyOneMinutes = () => {
  pattern = units(locale(21, 3)[0]);
  expected = units("fyrir %s mínútu");
};

export const elevenMinutes = () => {
  pattern = units(locale(11, 3)[0]);
  expected = units("fyrir %s mínútum");
};

export const minuteEndingMatchesCount = () => pattern === expected;
