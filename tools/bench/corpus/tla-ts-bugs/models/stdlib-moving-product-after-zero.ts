import incrmprod from "./module.js";

let tested = false;
let result = "";
let expected = "";

export const afterZero = () => {
  const p = incrmprod(1);
  p(0);
  result = String(p(2));
  tested = true;
  expected = "2";
};

export const afterOne = () => {
  const p = incrmprod(1);
  p(1);
  result = String(p(2));
  tested = true;
  expected = "2";
};

export const latestFactor = () => !tested || result === expected;
