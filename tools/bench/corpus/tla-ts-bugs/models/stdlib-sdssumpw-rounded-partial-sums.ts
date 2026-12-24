import sdssumpw from "./module.js";

let tested = false;
let result = "";
let expected = "";

export const splitBlocks = () => {
  tested = true;
  result = String(sdssumpw(129, new Float32Array([16777216, 1, ...new Float32Array(126), -16777216]), 1));
  expected = "1";
};

export const singleBlock = () => {
  tested = true;
  result = String(sdssumpw(128, new Float32Array([16777216, 1, ...new Float32Array(125), -16777216]), 1));
  expected = "1";
};

export const residualIsOne = () => !tested || result === expected;
