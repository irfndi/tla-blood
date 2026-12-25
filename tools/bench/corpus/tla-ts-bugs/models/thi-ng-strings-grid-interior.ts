import { grid } from "./module.js";

let tested = false;
let result = "";
let expected = "";

export const implicitFill = () => {
  tested = true;
  result = grid(1, 1, 4, 2, "*_/").split("\n")[1];
  expected = "/   /";
};

export const explicitFill = () => {
  tested = true;
  result = grid(1, 1, 4, 2, "*_/ ").split("\n")[1];
  expected = "/   /";
};

export const interiorStaysBlank = () => !tested || result === expected;
