import { calculateCombin } from "./module.js";

let tested = false;
let result = "";
let expected = "";

export const halfSample = () => {
  tested = true;
  result = String(Math.round(calculateCombin(1024, 512) / 1e297));
  expected = "4481254552";
};

export const smallSample = () => {
  tested = true;
  result = String(calculateCombin(8, 2));
  expected = "28";
};

export const combinationCount = () => !tested || result === expected;
