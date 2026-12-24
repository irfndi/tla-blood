import { line } from "./module.js";

let tested = false;
let result = "";
let expected = "";

export const fadeIn = () => {
  tested = true;
  result = line(0, 1, 1, true, true).take(3).join(",");
  expected = "1,1,1";
};

export const fadeOut = () => {
  tested = true;
  result = line(1, 0, 1, true, true).take(3).join(",");
  expected = "0,0,0";
};

export const heldGain = () => !tested || result === expected;
