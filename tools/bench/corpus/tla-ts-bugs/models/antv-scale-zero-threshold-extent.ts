import { Quantize } from "./module.js";

let tested = false;
let result = "";
let expected = "";

export const freezingBoundary = () => {
  tested = true;
  const scale = new Quantize();
  scale.update({ domain: [-2, 4], range: [1, 2, 3] });
  result = JSON.stringify(scale.invert(2));
  expected = "[0,2]";
};

export const positiveBoundary = () => {
  tested = true;
  const scale = new Quantize();
  scale.update({ domain: [0, 6], range: [1, 2, 3] });
  result = JSON.stringify(scale.invert(2));
  expected = "[2,4]";
};

export const middleBinMatchesThresholds = () => !tested || result === expected;
