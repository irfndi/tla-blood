import { singularize } from "./module.js";

let tested = false;
let result = "";
let expected = "";

export const oneAppendix = () => {
  tested = true;
  result = singularize("appendices");
  expected = "appendix";
};

export const oneMatrix = () => {
  tested = true;
  result = singularize("matrices");
  expected = "matrix";
};

export const singularMatchesNoun = () => !tested || result === expected;
