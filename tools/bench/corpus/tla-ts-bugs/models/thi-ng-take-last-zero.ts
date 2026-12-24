import { takeLast } from "./module.js";

let tested = false;
let result = "";
let expected = "";

export const zeroSlots = () => {
  tested = true;
  result = JSON.stringify([...takeLast(0, [4, 7])]);
  expected = "[]";
};

export const emptyHistory = () => {
  tested = true;
  result = JSON.stringify([...takeLast(2, [])]);
  expected = "[]";
};

export const noReadings = () => !tested || result === expected;
