import { delay } from "./module.js";

let tested = false;
let result = "";
let expected = "";

export const wrapped = () => {
  tested = true;
  const d = delay(3);
  d.next(0.25);
  d.next(0.5);
  d.next(0.75);
  d.next(1);
  result = String(d.tap(-1));
  expected = "0.75";
};

export const beforeWrap = () => {
  tested = true;
  const d = delay(3);
  d.next(0.5);
  d.next(0.75);
  d.next(1);
  result = String(d.tap(-1));
  expected = "0.75";
};

export const previousSample = () => !tested || result === expected;
