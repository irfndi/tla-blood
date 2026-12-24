import { equal } from "./package/src/op/functions/equal.js";

let tested = false;
let result = "";
let expected = "";

export const sameSize = () => {
  tested = true;
  result = String(equal({ length: 2, width: 4 }, { length: 2, width: 4 }));
  expected = "true";
};

export const differentWidth = () => {
  tested = true;
  result = String(equal({ length: 2, width: 4 }, { length: 2, width: 5 }));
  expected = "false";
};

export const dimensionsMatch = () => !tested || result === expected;
