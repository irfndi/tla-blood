import { modOsc, osc } from "./module.js";

let tested = false;
let result = "";
let expected = "";

export const modulated = () => {
  tested = true;
  result = String(modOsc((t) => t % 1, 0.125, 0, 1, 0, 0.25).next());
  expected = "0.25";
};

export const plain = () => {
  tested = true;
  result = String(osc((t) => t % 1, 0.125, 1, 0, 0.25).next());
  expected = "0.25";
};

export const startsAtQuarter = () => !tested || result === expected;
