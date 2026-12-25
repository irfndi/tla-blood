import { circle2 } from "./module.js";

let tested = false;
let result = "";
let expected = "";

export const numericInset = () => {
  const circle = circle2([0, 0], 3, { offset: -1 });
  tested = true;
  result = String(circle([2, 0]));
  expected = "0";
};

export const callbackInset = () => {
  const circle = circle2([0, 0], 3, { offset: () => -1 });
  tested = true;
  result = String(circle([2, 0]));
  expected = "0";
};

export const onInsetCircle = () => !tested || result === expected;
