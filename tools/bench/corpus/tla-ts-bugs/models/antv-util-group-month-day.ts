import group from "./module.js";

let tested = false;
let result = 0;
let expected = 0;

export const differentDates = () => {
  tested = true;
  result = group([{ m: 1, d: 23 }, { m: 12, d: 3 }], ["m", "d"]).length;
  expected = 2;
};

export const sameDate = () => {
  tested = true;
  result = group([{ m: 1, d: 23 }, { m: 1, d: 23 }], ["m", "d"]).length;
  expected = 1;
};

export const oneGroupPerDate = () => !tested || result === expected;
