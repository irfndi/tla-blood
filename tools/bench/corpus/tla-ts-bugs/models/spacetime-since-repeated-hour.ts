import spacetime from "./module.js";

let tested = false;
let result = "";
let expected = "";

export const repeatedTime = () => {
  tested = true;
  result = spacetime(1825565400000, "America/New_York").since(1825569000000).precise;
  expected = "in 1 hour";
};

export const ordinaryTime = () => {
  tested = true;
  result = spacetime(1825479000000, "America/New_York").since(1825482600000).precise;
  expected = "in 1 hour";
};

export const oneHourAhead = () => !tested || result === expected;
