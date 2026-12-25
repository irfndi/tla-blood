import { stagger } from "./module.js";

let tested = false;
let result = "";
let expected = "";

export const lastByName = () => {
  tested = true;
  result = String(stagger(0.1, {grid: [3, 3], from: "last"})(10, 11));
  expected = "0";
};

export const lastByIndex = () => {
  tested = true;
  result = String(stagger(0.1, {grid: [3, 3], from: 10})(10, 11));
  expected = "0";
};

export const lastStartsImmediately = () => !tested || result === expected;
