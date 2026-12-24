import { detect } from "./module.js";

let tested = false;
let result = "";
let expected = "";

export const tenths = () => {
  tested = true;
  result = String(detect([60,61,62,63,64,65,66,67,68,69,70,71].map(value => ({ value, duration: 0.1 }))).length);
  expected = "0";
};

export const halves = () => {
  tested = true;
  result = String(detect([60,61,62,63,64,65,66,67,68,69,70,71].map(value => ({ value, duration: 0.5 }))).length);
  expected = "0";
};

export const uniformHasNoKey = () => !tested || result === expected;
