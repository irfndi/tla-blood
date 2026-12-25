import { parse, toString } from "./module.js";

let offset = 0;
let expected = 0;

export const schedule = (after: boolean, weeks: 1 | 2) => {
  expected = after ? weeks : -weeks;
  offset = parse(toString({ weeks: expected })).weeks;
};

export const sameOffset = () => offset === expected;