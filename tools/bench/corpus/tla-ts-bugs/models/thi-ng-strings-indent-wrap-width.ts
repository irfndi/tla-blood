import { wordWrap } from "./module.js";

let tested = false;
let result = "";
let expected = "";

export const fourColumns = () => {
  tested = true;
  result = wordWrap(" AB C", { width: 4, hard: true }).split("\n").join("|");
  expected = " AB|C";
};

export const fiveColumns = () => {
  tested = true;
  result = wordWrap(" AB C", { width: 5, hard: true }).split("\n").join("|");
  expected = " AB C";
};

export const labelFits = () => !tested || result === expected;
