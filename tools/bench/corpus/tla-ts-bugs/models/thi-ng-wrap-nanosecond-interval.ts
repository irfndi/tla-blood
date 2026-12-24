import { wrap, inRange } from "./module.js";

let tested = false;
let result = "";
let expected = "";

export const fiveSeconds = () => {
  tested = true;
  result = String(inRange(wrap(5, 0, 1e-9), 0, 1e-9));
  expected = "true";
};

export const oneSecond = () => {
  tested = true;
  result = String(inRange(wrap(1, 0, 1e-9), 0, 1e-9));
  expected = "true";
};

export const phaseWithinPeriod = () => !tested || result === expected;
