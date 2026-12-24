import { Triangle } from "./module.js";

let tested = false;
let result = "";
let expected = "";

export const forward = () => {
  tested = true;
  result = String(new Triangle(10, 20, 50, 20, 10, 60).contains(10, 20));
  expected = "true";
};

export const reversed = () => {
  tested = true;
  result = String(new Triangle(10, 20, 10, 60, 50, 20).contains(10, 20));
  expected = "true";
};

export const cornerIncluded = () => !tested || result === expected;
