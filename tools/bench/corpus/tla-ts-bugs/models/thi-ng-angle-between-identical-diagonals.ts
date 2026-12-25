import { angleBetween3 } from "./module.js";

let tested = false;
let result = "";
let expected = "";

export const diagonal = () => {
  tested = true;
  result = String(angleBetween3([1, 1, 1], [1, 1, 1]));
  expected = "0";
};

export const alongX = () => {
  tested = true;
  result = String(angleBetween3([1, 0, 0], [1, 0, 0]));
  expected = "0";
};

export const noTurn = () => !tested || result === expected;
