import SuffixArray from "./package/suffix-array.js";

let tested = false;
let array = "";
let sixArray = "";
let didSortSixSuffixes = false;

export const sortSuffixes = () => {
  tested = true;
  array = JSON.stringify(Array.from(new SuffixArray("aaaaaaa").array));
};

export const sortSixSuffixes = () => {
  didSortSixSuffixes = true;
  sixArray = JSON.stringify(Array.from(new SuffixArray("aaaaaa").array));
};

export const suffixesAreSorted = () =>
  (!tested || array === "[6,5,4,3,2,1,0]") &&
  (!didSortSixSuffixes || sixArray === "[5,4,3,2,1,0]");
