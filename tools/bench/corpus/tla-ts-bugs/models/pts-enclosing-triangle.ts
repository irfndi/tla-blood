import { Circle } from "./module.js";

let tested = false;
let result = 0;
let expected = 0;

export const enclose = () => {
  tested = true;
  result = Circle.toTriangle(Circle.fromCenter([20, 20], 10), false)[1][1];
  expected = 30;
};

export const inscribe = () => {
  tested = true;
  result = Circle.toTriangle(Circle.fromCenter([20, 20], 10), true)[1][1];
  expected = 25;
};

export const baseMatchesChoice = () => !tested || result === expected;
