import { spell } from "./module.js";

let tested = false;
let result = "";
let expected = "";

export const highTriad = () => {
  tested = true;
  result = spell(["G9", "B9", "D10"]).join(" ");
  expected = "G9 B9 D10";
};

export const middleTriad = () => {
  tested = true;
  result = spell(["G4", "B4", "D5"]).join(" ");
  expected = "G4 B4 D5";
};

export const keepsOctaves = () => !tested || result === expected;
