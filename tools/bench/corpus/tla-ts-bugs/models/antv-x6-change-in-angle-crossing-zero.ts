import { Point } from "./module.js";

let tested = false;
let result = "";
let expected = "";

export const leftHandle = () => {
  tested = true;
  result = String(new Point(-1, 1).changeInAngle(0, 2));
  expected = "-90";
};

export const rightHandle = () => {
  tested = true;
  result = String(new Point(1, -1).changeInAngle(0, -2));
  expected = "-90";
};

export const signedQuarterTurn = () => !tested || result === expected;
