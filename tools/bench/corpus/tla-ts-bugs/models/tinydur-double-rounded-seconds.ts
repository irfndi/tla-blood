import { format } from "./module.js";

let tested = false;
let result = "";
let expected = "";

export const belowHalf = () => {
  tested = true;
  result = String(format(1499.75, { units: 1 }));
  expected = "1s";
};

export const aboveHalf = () => {
  tested = true;
  result = String(format(1500.25, { units: 1 }));
  expected = "2s";
};

export const nearestSecond = () => !tested || result === expected;
