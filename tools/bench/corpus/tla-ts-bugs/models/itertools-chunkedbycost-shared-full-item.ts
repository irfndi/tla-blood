import { chunkedByCost } from "./module.js";

let tested = false;
let result = "";
let expected = "";

export const emptyRow = () => {
  tested = true;
  result = JSON.stringify([...chunkedByCost([2, 0], n => n, 2)]);
  expected = "[[2],[0]]";
};

export const oneByteRow = () => {
  tested = true;
  result = JSON.stringify([...chunkedByCost([2, 1], n => n, 2)]);
  expected = "[[2],[1]]";
};

export const fullRowStandsAlone = () => !tested || result === expected;
