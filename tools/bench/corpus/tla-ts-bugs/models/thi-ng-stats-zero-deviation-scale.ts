import { sd } from "./module.js";

let tested = false;
let result = "";
let expected = "";

export const zeroScale = () => {
  tested = true;
  result = String([...sd(2, 0, [0, 1])][0]);
  expected = "0";
};

export const halfScale = () => {
  tested = true;
  result = String([...sd(2, 0.5, [0, 1])][0]);
  expected = "0.25";
};

export const deviationUsesScale = () => !tested || result === expected;
