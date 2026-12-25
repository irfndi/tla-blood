import { mean, range, take, transduce } from "./module.js";

let tested = false;
let result = "";
let expected = "";

export const rangeTicks = () => {
  tested = true;
  result = String(transduce(take(2), mean(), range(2, 6)));
  expected = "2.5";
};

export const arrayTicks = () => {
  tested = true;
  result = String(transduce(take(2), mean(), [2, 3, 4, 5]));
  expected = "2.5";
};

export const midpointMatchesTicks = () => !tested || result === expected;
