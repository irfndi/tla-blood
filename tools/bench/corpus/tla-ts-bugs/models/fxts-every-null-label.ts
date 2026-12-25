import { every } from "./module.js";

let tested = false;
let result = "";
let expected = "";

export const missingName = () => {
  tested = true;
  result = String(every(name => name, ["Ada", null]));
  expected = "false";
};

export const bothNamed = () => {
  tested = true;
  result = String(every(name => name, ["Ada", "Ben"]));
  expected = "true";
};

export const namesMatch = () => !tested || result === expected;
