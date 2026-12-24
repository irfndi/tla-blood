import { Music } from "./module.js";

let tested = false;
let result = "";
let expected = "";

export const doubleFlat = () => {
  tested = true;
  result = new Music().getRelativeNoteName("c", 10);
  expected = "cbb";
};

export const singleFlat = () => {
  tested = true;
  result = new Music().getRelativeNoteName("c", 11);
  expected = "cb";
};

export const spellingMatchesPitch = () => !tested || result === expected;
