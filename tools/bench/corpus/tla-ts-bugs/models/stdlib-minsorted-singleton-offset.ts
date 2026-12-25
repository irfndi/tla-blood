import minsorted from "./module.js";

let tested = false;
let result = "";
let expected = "";

export const secondBid = () => {
  tested = true;
  result = String(minsorted.ndarray(1, [10, 20], 1, 1));
  expected = "20";
};

export const firstBid = () => {
  tested = true;
  result = String(minsorted.ndarray(1, [10, 20], 1, 0));
  expected = "10";
};

export const minimumIsSelectedBid = () => !tested || result === expected;
