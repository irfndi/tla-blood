import { ColumnTable } from "./module.js";
import { BitSet } from "./package/src/table/BitSet.js";

let tested = false;
let result = "";
let expected = "";

function measurements() {
  const mask = new BitSet(5);
  for (let i = 1; i < 5; i++) mask.set(i);
  return new ColumnTable({ x: [1, 2, 3, 4, 5] }, ["x"], mask);
}

export const overlap = () => {
  tested = true;
  result = String(measurements().slice(2, -3).array("x"));
  expected = "";
};

export const interior = () => {
  tested = true;
  result = String(measurements().slice(1, -1).array("x"));
  expected = "3,4";
};

export const sliceBounds = () => !tested || result === expected;
