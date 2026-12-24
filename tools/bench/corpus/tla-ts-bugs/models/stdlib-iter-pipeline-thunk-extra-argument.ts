import iterThunk from "./module.js";

let tested = false;
let result = "";
let expected = "";

const countBatch = (it, ...extra) => Array.from(it).length + extra.length;

export const countDeferred = () => {
  tested = true;
  result = String(iterThunk(countBatch, 3)([1, 2].values()));
  expected = "3";
};

export const countDirect = () => {
  tested = true;
  result = String(countBatch([1, 2].values(), 3));
  expected = "3";
};

export const threeReadings = () => !tested || result === expected;
