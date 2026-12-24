import incrmmin from "./module.js";

let tested = false;
let result = "";
let expected = "";

export const slideWindow = () => {
  tested = true;
  const m = incrmmin(2);
  m(1);
  m(0);
  result = Object.is(m(-0), -0) ? "-0" : "+0";
  expected = "-0";
};

export const fillWindow = () => {
  tested = true;
  const m = incrmmin(2);
  m(0);
  result = Object.is(m(-0), -0) ? "-0" : "+0";
  expected = "-0";
};

export const minimumKeepsSign = () => !tested || result === expected;
