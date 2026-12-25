import { arc } from "./module.js";

let tested = false;
let result = "";
let expected = "";

export const decreasing = () => {
  const a = arc([0,0],5,0,1,0);
  tested = true;
  result = String(a.equiv(a.copy()));
  expected = "true";
};

export const increasing = () => {
  const a = arc([0,0],5,0,0,1);
  tested = true;
  result = String(a.equiv(a.copy()));
  expected = "true";
};

export const copyMatches = () => !tested || result === expected;
