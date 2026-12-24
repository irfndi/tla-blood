import { pan } from "./module.js";

let tested = false;
let result = "";
let expected = "";

export const centeredSample = () => {
  tested = true;
  const p = pan(0);
  expected = String(p.next(0.5));
  result = String(p.deref());
};

export const silence = () => {
  tested = true;
  const p = pan(0);
  expected = String(p.next(0));
  result = String(p.deref());
};

export const currentFrame = () => !tested || result === expected;
