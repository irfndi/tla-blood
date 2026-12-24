import { km } from "./module.js";

let tested = false;
let result = "";
let expected = "";

export const earlierSecond = () => {
  tested = true;
  result = km.prevSecond.split("").map(c => c.charCodeAt(0)).join("-");
  expected = "6044-6071-6035-6070-6033-6072-6040-6075-6035";
};

export const laterSecond = () => {
  tested = true;
  result = km.nextSecond.split("").map(c => c.charCodeAt(0)).join("-");
  expected = "6044-6071-6035-6070-6033-6072-6036-6035-6098-6033-6070-6036-6091";
};

export const earlierMinute = () => {
  tested = true;
  result = km.prevMinute.split("").map(c => c.charCodeAt(0)).join("-");
  expected = "6035-6070-6033-6072-6040-6075-6035";
};

export const unitMatches = () => !tested || result === expected;
