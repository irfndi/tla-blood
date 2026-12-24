import { matches } from "./package/src/helpers/selection.js";
import { Table } from "./module.js";

let tested = false;
let result = "";
let expected = "";

export const globalPrefix = () => {
  tested = true;
  result = String(matches(/^sales/g)(new Table({ salesQ1: [3], salesQ2: [4] })));
  expected = "salesQ1,salesQ2";
};

export const plainPrefix = () => {
  tested = true;
  result = String(matches(/^sales/)(new Table({ salesQ1: [3], salesQ2: [4] })));
  expected = "salesQ1,salesQ2";
};

export const bothQuarters = () => !tested || result === expected;
