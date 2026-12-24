import { he } from "./module.js";

const units = (text: string) => text.split("").map((c) => c.charCodeAt(0)).join(",");

let tested = false;
let result = "";
let expected = "";

export const insertRight = () => {
  tested = true;
  result = units(he.documenteditorcontainer["Insert columns to the right"]);
  expected = units("הכנס עמודות מימין");
};

export const insertLeft = () => {
  tested = true;
  result = units(he.documenteditorcontainer["Insert columns to the left"]);
  expected = units("הכנס עמודות משמאל");
};

export const columnDirectionMatches = () => !tested || result === expected;
