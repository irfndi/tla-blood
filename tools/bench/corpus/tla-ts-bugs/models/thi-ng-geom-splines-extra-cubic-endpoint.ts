import { sampleCubicArray } from "./module.js";

let tested = false;
let result = "";
let expected = "";

export const omitLast = () => {
  tested = true;
  result = String(sampleCubicArray([[[0,0],[1,2],[2,2],[3,0]]], false, {num: 2, last: false}).length);
  expected = "2";
};

export const includeLast = () => {
  tested = true;
  result = String(sampleCubicArray([[[0,0],[1,2],[2,2],[3,0]]], false, {num: 2, last: true}).length);
  expected = "3";
};

export const sampleCountMatchesChoice = () => !tested || result === expected;
