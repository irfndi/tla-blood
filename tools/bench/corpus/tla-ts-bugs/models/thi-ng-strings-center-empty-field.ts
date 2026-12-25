import { center } from "./module.js";

let tested = false;
let result = "";
let expected = "";

export const missingStatus = () => {
  tested = true;
  result = center(6, "<>")(null);
  expected = "<><><>";
};

export const presentStatus = () => {
  tested = true;
  result = center(6, "<>")("OK");
  expected = "<>OK<>";
};

export const matchesField = () => !tested || result === expected;
