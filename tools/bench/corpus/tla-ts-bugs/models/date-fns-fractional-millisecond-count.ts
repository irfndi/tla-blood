import { secondsToMilliseconds } from "./module.js";

let tested = false;
let result = 0;
let expected = 0;

export const partial = () => {
  tested = true;
  result = secondsToMilliseconds(1.0625);
  expected = 1062;
};

export const whole = () => {
  tested = true;
  result = secondsToMilliseconds(1.5);
  expected = 1500;
};

export const fullMilliseconds = () => !tested || result === expected;
