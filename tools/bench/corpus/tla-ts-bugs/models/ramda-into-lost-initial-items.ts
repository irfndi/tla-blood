import * as R from "./module.js";

let tested = false;
let result = "";
let expected = "";

export const existingOrder = () => {
  tested = true;
  result = R.into([10], R.map(R.inc), [2, 4]).join(",");
  expected = "10,3,5";
};

export const allNewOrders = () => {
  tested = true;
  result = R.into([], R.map(R.inc), [9, 2, 4]).join(",");
  expected = "10,3,5";
};

export const keepsAllOrders = () => !tested || result === expected;
