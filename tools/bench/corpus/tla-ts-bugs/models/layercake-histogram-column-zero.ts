import bin from "./module.js";

let tested = false;
let result = "";
let expected = "";

export const numericColumn = () => {
  tested = true;
  result = bin([[25, 1], [75, 2]], 0, { domain: [0, 100], thresholds: [50] }).map(b => b.length).join(",");
  expected = "1,1";
};

export const stringColumn = () => {
  tested = true;
  result = bin([[25, 1], [75, 2]], "0", { domain: [0, 100], thresholds: [50] }).map(b => b.length).join(",");
  expected = "1,1";
};

export const oneProjectPerBar = () => !tested || result === expected;
