import { Sequence } from "./module.js";

let tested = false;
let result = "";
let expected = "";

export const streetSides = () => {
  tested = true;
  result = JSON.stringify([...Sequence.of(1, 2, 3).groupBy(n => n % 2).values()]);
  expected = "[[1,3],[2]]";
};

export const emptyStreet = () => {
  tested = true;
  result = JSON.stringify([...Sequence.of().groupBy(n => n % 2).values()]);
  expected = "[]";
};

export const groupsKeepNumbers = () => !tested || result === expected;
