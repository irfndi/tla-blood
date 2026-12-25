import * as R from "./module.js";

let tested = false;
let result = "";
let expected = "";

export const nextSession = () => {
  tested = true;
  result = R.into([], R.reduceBy((a, x) => x === 0 ? R.reduced(a) : x, 0, () => "price"), [12, 0, 18]).join("|");
  expected = "price,12";
};

export const oneSession = () => {
  tested = true;
  result = R.into([], R.reduceBy((a, x) => x === 0 ? R.reduced(a) : x, 0, () => "price"), [12]).join("|");
  expected = "price,12";
};

export const keepsClosingPrice = () => !tested || result === expected;
