import Qty from "./module.js";

let base = "";
let expected = "";

export const checkGross = () => {
  base = Qty("1 gross").toBase().toString();
  expected = "144 each";
};

export const checkDozen = () => {
  base = Qty("1 dozen").toBase().toString();
  expected = "12 each";
};

export const grossIs144Each = () => base === expected;
