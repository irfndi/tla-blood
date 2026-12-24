import sort from "./package/lib/index.js";

let didSortSpaces = false;
let sorted = "";
let letters = "";
let didSortNumbers = false;
let numbered = "";

const sortCopy = (items: string[]) => {
  const original = JSON.stringify(items);
  const result = sort(items);
  if (result === items || JSON.stringify(items) !== original) return "input changed or reused";
  return JSON.stringify(result);
};

export const sortWithTrailingSpace = () => {
  didSortSpaces = true;
  sorted = sortCopy(["ac", "a ", "ab"]);
  letters = sortCopy(["b", " ", "a"]);
};

export const sortNumberedItems = () => {
  didSortNumbers = true;
  numbered = sortCopy(["item10", "item2"]);
};

export const resultIsSorted = () =>
  (!didSortSpaces || (sorted === '["a ","ab","ac"]' && letters === '[" ","a","b"]')) &&
  (!didSortNumbers || numbered === '["item2","item10"]');