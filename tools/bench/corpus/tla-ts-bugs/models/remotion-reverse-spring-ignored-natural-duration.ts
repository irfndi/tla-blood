import { spring } from "./module.js";

let tested = false;
let result = "";
let expected = "";

export const withThreshold = () => {
  tested = true;
  result = String(spring({fps: 30, frame: 30, reverse: true, durationRestThreshold: 0.001}));
  expected = "0";
};

export const withoutThreshold = () => {
  tested = true;
  result = String(spring({fps: 30, frame: 30, reverse: true}));
  expected = "0";
};

export const springHasReturned = () => !tested || result === expected;
