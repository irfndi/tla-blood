import { Path } from "./module.js";

let tested = false;
let result = "";
let expected = "";

export const afterLine = () => {
  tested = true;
  result = String(new Path().moveTo(10, 0).lineTo(20, 0).moveTo(40, 0).arcTo(10, 10, 0, 0, 1, 60, 0).bbox().y);
  expected = "-10";
};

export const standalone = () => {
  tested = true;
  result = String(new Path().moveTo(40, 0).arcTo(10, 10, 0, 0, 1, 60, 0).bbox().y);
  expected = "-10";
};

export const sameArcTop = () => !tested || result === expected;
