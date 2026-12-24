import { interpolatorSplineBasisClosed } from "./package/src/index.js";

let tested = false;
let result = "";
let expected = "";

export const earlierCycle = () => {
  tested = true;
  result = String(interpolatorSplineBasisClosed([0, 48, 0])(-1.25));
  expected = "23";
};

export const currentCycle = () => {
  tested = true;
  result = String(interpolatorSplineBasisClosed([0, 48, 0])(0.25));
  expected = "23";
};

export const lightnessRepeats = () => !tested || result === expected;
