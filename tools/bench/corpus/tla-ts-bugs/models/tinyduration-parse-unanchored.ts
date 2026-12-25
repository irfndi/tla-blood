import { parse } from "./module.js";

let tested = false;
let order = "";
let trailing = "";
let valid = "";
let didCheckValid = false;

const run = (text: string) => {
  try {
    return JSON.stringify(parse(text));
  } catch {
    return "throws";
  }
};

export const checkInvalid = () => {
  tested = true;
  order = run("P1M1Y");
  trailing = run("P1Dfoo");
};

export const checkValid = () => {
  didCheckValid = true;
  valid = run("P1Y1M");
};

export const invalidDurationsThrow = () =>
  (!tested || (order === "throws" && trailing === "throws")) &&
  (!didCheckValid || valid === '{"years":1,"months":1}');