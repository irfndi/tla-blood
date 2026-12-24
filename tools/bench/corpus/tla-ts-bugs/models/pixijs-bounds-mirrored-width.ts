import { Bounds } from "./module.js";

let tested = false;
let result = "";
let expected = "";

export const mirror = () => {
  tested = true;
  result = String(new Bounds(10, 0, 30, 20).scale(-1, 1).width);
  expected = "20";
};

export const identity = () => {
  tested = true;
  result = String(new Bounds(10, 0, 30, 20).scale(1, 1).width);
  expected = "20";
};

export const keepsWidth = () => !tested || result === expected;
