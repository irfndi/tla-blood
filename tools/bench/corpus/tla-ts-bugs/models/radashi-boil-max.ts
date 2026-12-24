import { boil } from "./module.js";

let tested = false;
let result = "";
let expected = "";

export const directMax = () => {
  tested = true;
  result = String(boil([4, 9], Math.max));
  expected = "9";
};

export const pairMax = () => {
  tested = true;
  result = String(boil([4, 9], (a, b) => Math.max(a, b)));
  expected = "9";
};

export const winnerIsNine = () => !tested || result === expected;
