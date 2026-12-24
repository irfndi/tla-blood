import { from, StrictEqualityComparer } from "./module.js";

let tested = false;
let result = "";
let expected = "";

export const exportedComparer = () => {
  tested = true;
  result = from([NaN, 2]).except([NaN], StrictEqualityComparer).toArray().join(",");
  expected = "NaN,2";
};

export const inlineComparer = () => {
  tested = true;
  result = from([NaN, 2]).except([NaN], (a, b) => a === b).toArray().join(",");
  expected = "NaN,2";
};

export const defaultComparer = () => {
  tested = true;
  result = from([NaN, 2]).except([NaN]).toArray().join(",");
  expected = "2";
};

export const boundMethod = () => {
  const inventory = from([1, 2, 3]);
  const remaining: (omit: number[]) => Iterable<number> =
    inventory.except.bind(inventory);
  tested = true;
  result = from([[2], [1, 3]]).selectMany(remaining).toArray().join(",");
  expected = "1,3,2";
};

export const strictDifference = () => !tested || result === expected;
