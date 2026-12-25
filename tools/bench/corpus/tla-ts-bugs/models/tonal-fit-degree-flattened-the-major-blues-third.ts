import { fitDegree } from "./module.js";

let tested = false;
let result = "";
let expected = "";

export const majorThird = () => {
  tested = true;
  result = fitDegree("3", "C5", { scale: "C major blues" });
  expected = "3";
};

export const minorThird = () => {
  tested = true;
  result = fitDegree("b3", "C5", { scale: "C major blues" });
  expected = "b3";
};

export const keepsMatchingThird = () => !tested || result === expected;
