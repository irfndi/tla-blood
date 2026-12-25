import { comp, partition, length, take, mean, transduce } from "./module.js";

let tested = false;
let result = "";
let expected = "";

export const partialBox = () => {
  tested = true;
  result = String(transduce(comp(partition(2, true), length(), take(2)), mean(), [1, 2, 3]));
  expected = "1.5";
};

export const spareCapacity = () => {
  tested = true;
  result = String(transduce(comp(partition(2, true), length(), take(3)), mean(), [1, 2, 3]));
  expected = "1.5";
};

export const meanMatchesBoxes = () => !tested || result === expected;
