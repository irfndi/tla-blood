import { detect } from "./module.js";

let tested = false;
let result = "";
let expected = "";

export const inferFifth = () => {
  tested = true;
  result = detect(["C", "E", "Bb"], { exclude: ["7no5"] }).join(",");
  expected = "";
};

export const listedOnly = () => {
  tested = true;
  result = detect(["C", "E", "Bb"], { exclude: ["7no5"], missingFifth: false }).join(",");
  expected = "";
};

export const excludedTypeStaysOut = () => !tested || result === expected;
