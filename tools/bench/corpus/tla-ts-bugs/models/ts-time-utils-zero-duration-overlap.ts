import { createInterval, intervalsOverlap } from "./module.js";

let tested = false;
let result = false;
let expected = false;

export const marker = () => {
  tested = true;
  result = intervalsOverlap(createInterval(0, 60000), createInterval(30000, 30000));
  expected = false;
};

export const booking = () => {
  tested = true;
  result = intervalsOverlap(createInterval(0, 60000), createInterval(30000, 45000));
  expected = true;
};

export const matchesSharedTime = () => !tested || result === expected;
