import { transduce, scan, juxtR, some, count, last } from "./module.js";

let tested = false;
let result = "";
let expected = "";

export const emptyBin = () => {
  tested = true;
  result = JSON.stringify(transduce(scan(juxtR(some(x => x === 0), count())), last(), [4, 0, 7]));
  expected = "[true,2]";
};

export const noEmptyBin = () => {
  tested = true;
  result = JSON.stringify(transduce(scan(juxtR(some(x => x === 0), count())), last(), [4, 1, 7]));
  expected = "[false,3]";
};

export const finalPairMatchesBins = () => !tested || result === expected;
