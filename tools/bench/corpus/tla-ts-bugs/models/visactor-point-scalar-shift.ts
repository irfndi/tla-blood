import { Point } from "./module.js";

let tested = false;
let result = "";
let expected = "";

export const scalarShift = () => {
  tested = true;
  result = String(new Point(2, 3).add(5)?.x);
  expected = "7";
};

export const vectorShift = () => {
  tested = true;
  result = String(new Point(2, 3).add({x: 5, y: 5})?.x);
  expected = "7";
};

export const shiftReturnedPoint = () => !tested || result === expected;
