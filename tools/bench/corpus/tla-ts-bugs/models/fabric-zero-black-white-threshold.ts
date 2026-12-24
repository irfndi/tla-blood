import { Color } from "./module.js";

let tested = false;
let result = "";
let expected = "";

export const zeroThreshold = () => {
  tested = true;
  result = JSON.stringify(new Color([255, 0, 0]).toBlackWhite(0).getSource());
  expected = "[255,255,255,1]";
};

export const oneThreshold = () => {
  tested = true;
  result = JSON.stringify(new Color([255, 0, 0]).toBlackWhite(1).getSource());
  expected = "[255,255,255,1]";
};

export const redStaysWhite = () => !tested || result === expected;
