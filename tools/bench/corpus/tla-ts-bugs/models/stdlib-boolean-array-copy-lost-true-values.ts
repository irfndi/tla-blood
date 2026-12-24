import BooleanArray from "./module.js";

let tested = false;
let result = "";
let expected = "";

export const copyFlags = () => {
  const flags = new BooleanArray([true, false, false, true]);
  tested = true;
  result = new BooleanArray(flags).toString();
  expected = "true,false,false,true";
};

export const plainFlags = () => {
  tested = true;
  result = new BooleanArray([true, false, false, true]).toString();
  expected = "true,false,false,true";
};

export const flagsPreserved = () => !tested || result === expected;
