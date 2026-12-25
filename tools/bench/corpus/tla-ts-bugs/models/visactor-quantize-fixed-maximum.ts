import { QuantizeScale } from "./module.js";

let tested = false;
let result = "";
let expected = "";

export const roundMinimum = () => {
  tested = true;
  result = String(new QuantizeScale().domain([12, 87]).niceMin(5).domain());
  expected = "0,87";
};

export const roundBoth = () => {
  tested = true;
  result = String(new QuantizeScale().domain([12, 87]).nice(5).domain());
  expected = "0,100";
};

export const domainMatchesRounding = () => !tested || result === expected;
