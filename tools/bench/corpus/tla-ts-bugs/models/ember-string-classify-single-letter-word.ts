import { classify } from "./module.js";

let tested = false;
let result = "";
let expected = "";

export const spacedLabel = () => {
  if (tested) return;
  tested = true;
  result = classify("pick a color");
  expected = "PickAColor";
};

export const camelLabel = () => {
  if (tested) return;
  tested = true;
  result = classify("pickAColor");
  expected = "PickAColor";
};

export const sameComponentName = () => !tested || result === expected;
