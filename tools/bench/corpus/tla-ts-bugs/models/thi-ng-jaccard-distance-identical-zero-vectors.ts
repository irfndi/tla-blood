import { distJaccard } from "./module.js";

let tested = false;
let result = "";
let expected = "";

export const noneSelected = () => {
  tested = true;
  result = String(distJaccard([0, 0], [0, 0]));
  expected = "0";
};

export const oneSelected = () => {
  tested = true;
  result = String(distJaccard([1, 0], [1, 0]));
  expected = "0";
};

export const equalResponses = () => !tested || result === expected;
